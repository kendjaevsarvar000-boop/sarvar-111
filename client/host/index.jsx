function startSarvarSync(mode) {
    var project = app.project;
    if (!project) return "Loyiha ochilmagan!";

    var seq = project.activeSequence;
    if (!seq) return "Aktiv sekvensiya topilmadi!";

    if (mode === "all") {
        return "111: Butun taymlayn tahlil qilinmoqda... (" + seq.name + ")";
    } else if (mode === "selected") {
        return "111: Tanlangan kliplar tahlil qilinmoqda...";
    } else if (mode === "bins") {
        return "111: Papkalardagi fayllar yig'ilmoqda...";
    }
}
