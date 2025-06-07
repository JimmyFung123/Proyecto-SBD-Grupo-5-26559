--MUSEO NACIONAL DE ARTE ROMANO
update lugar_geografico set nombre='MERIDA' where id=15;
update lugar_geografico set nombre='BADAJOZ' where id=16;
update museos set nombre='MUSEO NACIONAL DE ARTE ROMANO',fecha_fundacion='1838-01-01',
mision='RECLAMAR SU PAPEL COMO CENTRO DE INVESTIGACION RELACIONADO A LA ROMANIDAD' where id=7;

--planta baja, sala 2
update obras set nombre='CERES', fecha_elaboracion='0001-01-01',tematica='MITOLOGIA', tamano='NO ESPECIFICADAS',
periodo='ROMANO',descrip_material='MARMOL' where id=22;
update obras set descrip_mov_art_est='ESCULTURA FEMENINA REPRESENTANTE DE LA DIVINIDAD PROTECTORA DE LA AGRICULTURA, COSECHAS Y FECUNDIDAD' where id=22;
--piso 2, sala 6
update obras set nombre='EL PANADERO', fecha_elaboracion='0001-01-01',tematica='RETRATO', tamano='NO ESPECIFICADAS',
periodo='ROMANO', descrip_material='MARMOL' where id=23;
update obras set descrip_mov_art_est='RETRATO MASCULINO PRIVADO, PROCEDE DEL ANTIGUO CUARTEL DE ARTILLERIA DE HERNAN CORTES' 
where id=23;
--piso 2, sala 7
update obras set nombre='ESTELA DE LUTATIA LUPATA', fecha_elaboracion='0101-01-01', tematica='FUNERARIA', tamano='NO ESPECIFICADAS',
periodo='ROMANO', descrip_material='MARMOL' where id=24;
update obras set descrip_mov_art_est='MONUMENTO FUNERARIO EMERITENSE QUE ACOJE LA IMAGEN DE LA DIFUNTA' where id=24;

--MUSEO NACIONAL DART DE CATALUNYA
--artista Peter Rubens 1577-1640
--sala 031, planta baja
update obras set nombre='LA VIRGEN Y EL NIÑO CON SANTA ISABEL Y SAN JUAN', fecha_elaboracion='1618-01-01',tematica='RELIGION',tamano='LARGO X ANCHO: 152,5 X 114',
periodo='BARROCO FLAMENCO',descrip_mov_art_est='EL BARROCO FLAMENCO DESTACA POR SU REALISMO, DINAMISMO, COLORES BRILLANTES Y TEMAS RELOGIOSOS',
descrip_material='OLEO SOBRE LIENZO' where id=19;
--artista Andrea Vaccaro 1604-1670
--sala 38, planta baja
update obras set nombre='TOBIAS CURA LA CEGUERA DE SU PADRE',fecha_elaboracion='1667-01-01',tematica='RELIGION',tamano='LARGO X ANCHO: 200.5 x 264',
periodo='RENACIMIENTO Y BARROCO', descrip_mov_art_est='EL BARROCO NAPOLITANO DESTACA POR SU DRAMATISMO, REALISMO Y EXPRESIVIDAD' where id=20;
--artista Domenikos theotokopoulos(El greco)1540/1541-1614
--sala 33, planta baja
update obras set nombre='SAN PEDRO Y SAN PABLO', fecha_elaboracion='1595-01-01', tematica='RELIGION', tamano= 'LARGO X ANCHO: 116 X 91,8', periodo='RENACIMIENTO Y BARROCO',
descrip_mov_art_est='MANIERISMO DESTACA POR SU EXPRESIVIDAD, COLORES VIBRANTES Y FIGURAS ALARGADAS' where id=21;
update obras set descrip_material='OLEO SOBRE LIENZO' where id=21;
