const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

const db = admin.firestore();

function toRad(x) {
  return x * Math.PI / 180;
}

function distanceKm(lat1, lon1, lat2, lon2) {
  const R = 6371;
  const dLat = toRad(lat2 - lat1);
  const dLon = toRad(lon2 - lon1);

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRad(lat1)) *
      Math.cos(toRad(lat2)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);

  return R * (2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a)));
}

exports.autoAssignOnBookingCreate = functions.firestore
  .document("bookings/{bookingId}")
  .onCreate(async (snap, context) => {
    const booking = snap.data();
    const bookingId = context.params.bookingId;

    const lat = booking.lat || 0;
    const lng = booking.lng || 0;
    const district = booking.district || "";

    const MAX_RADIUS_KM = 10; // 🔥 configurable
    const LOAD_WEIGHT = 0.5;

    // 👉 PHLEBO
    const phleboSnap = await db
      .collection("phlebos")
      .where("district", "==", district)
      .where("isAvailable", "==", true)
      .get();

    let bestPhlebo = null;
    let bestScore = Number.MAX_VALUE;

    phleboSnap.forEach((doc) => {
      const p = doc.data();

      const d = distanceKm(lat, lng, p.lat || 0, p.lng || 0);

      if (d > MAX_RADIUS_KM) return; // 🔥 radius filter

      const load = p.currentLoad || 0;
      const maxLoad = p.maxLoad || 20;

      if (load >= maxLoad) return; // 🔥 load cap

      const score = d + load * LOAD_WEIGHT;

      if (score < bestScore) {
        bestScore = score;
        bestPhlebo = { id: doc.id, name: p.name };
      }
    });

    // 👉 RUNNER
    const runnerSnap = await db
      .collection("runners")
      .where("district", "==", district)
      .where("isAvailable", "==", true)
      .get();

    let bestRunner = null;
    let bestRunnerScore = Number.MAX_VALUE;

    runnerSnap.forEach((doc) => {
      const r = doc.data();

      const d = distanceKm(lat, lng, r.lat || 0, r.lng || 0);

      if (d > MAX_RADIUS_KM) return;

      const load = r.currentLoad || 0;
      const maxLoad = r.maxLoad || 50;

      if (load >= maxLoad) return;

      const score = d + load * LOAD_WEIGHT;

      if (score < bestRunnerScore) {
        bestRunnerScore = score;
        bestRunner = { id: doc.id, name: r.name };
      }
    });

    // 👉 SERVICE POINT (nearest)
    const spSnap = await db
      .collection("service_points")
      .where("district", "==", district)
      .get();

    let bestSP = null;
    let bestDist = Number.MAX_VALUE;

    spSnap.forEach((doc) => {
      const s = doc.data();
      const d = distanceKm(lat, lng, s.lat || 0, s.lng || 0);

      if (d < bestDist) {
        bestDist = d;
        bestSP = { id: doc.id, name: s.name };
      }
    });

    // 👉 UPDATE BOOKING + LOADS + LOG
    const updates = {
      phleboId: bestPhlebo?.id || null,
      phleboName: bestPhlebo?.name || null,
      runnerId: bestRunner?.id || null,
      runnerName: bestRunner?.name || null,
      servicePointId: bestSP?.id || null,
      servicePointName: bestSP?.name || null,
      status: "Assigned",
      assignedAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    const batch = db.batch();

    // booking update
    batch.update(snap.ref, updates);

    // 🔥 increment loads
    if (bestPhlebo?.id) {
      const ref = db.collection("phlebos").doc(bestPhlebo.id);
      batch.update(ref, {
        currentLoad: admin.firestore.FieldValue.increment(1),
        lastAssignedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }

    if (bestRunner?.id) {
      const ref = db.collection("runners").doc(bestRunner.id);
      batch.update(ref, {
        currentLoad: admin.firestore.FieldValue.increment(1),
        lastAssignedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }

    // 🧾 assignment log
    const logRef = db.collection("assignment_logs").doc();
    batch.set(logRef, {
      bookingId,
      phleboId: bestPhlebo?.id || null,
      runnerId: bestRunner?.id || null,
      servicePointId: bestSP?.id || null,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      type: "AUTO_ASSIGN",
    });

    await batch.commit();

    return null;
  });