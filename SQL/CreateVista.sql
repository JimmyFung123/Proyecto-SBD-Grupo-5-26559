CREATE OR REPLACE VIEW vista_obras_formulario_artista AS
SELECT o.id AS id_obra, o.nombre AS obra, o.tipo, 
    o.descrip_mov_art_est AS descripcion,
    m.nombre AS museo, ao.id_artista
FROM obras o, art_ob ao, historico_obras_mov h, museos m
WHERE ao.id_obra = o.id AND o.id = h.id_obra AND h.id_museo1 = m.id;