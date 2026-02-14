public.cine_show;
select * from public.cine_reservations;
select * from public.cine_shows;

/* Consulta inicial */
SELECT * FROM public.cine_reservations
ORDER BY id ASC;

/* --- Creación de Función --- */
CREATE OR REPLACE FUNCTION fn_validar_seats()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.seats IS NULL OR NEW.seats <= 0 THEN
        RAISE EXCEPTION 'No se permite insertar valores negativos';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

/* --- Creación de Trigger --- */
CREATE OR REPLACE TRIGGER trg_validar_seats
BEFORE INSERT ON public.cine_reservations
FOR EACH ROW
EXECUTE FUNCTION fn_validar_seats();

/* --- Prueba de Inserción --- */
INSERT INTO public.cine_reservations (id,customer_name, seats, status, created_at,show_id)
VALUES (3,'raul', 2, 'RESERVED' , current_date,1);

INSERT INTO public.cine_reservations (customer_name, seats, status, created_at, show_id)
VALUES ('mario', 0, 'RESERVED', current_date,1); /* Fallará por el trigger */

/* --- Creación de Vista --- */
/* Paso 1: Analizar tablas */
SELECT * FROM public.cine_shows;
SELECT * FROM public.cine_reservations;

/* Paso 2: Construir consulta JOIN */
SELECT p.status, m.id, m.movie_title, m.room
FROM public.cine_reservations AS p
INNER JOIN public.cine_shows AS m ON p.show_id = m.id
WHERE p.status = 'RESERVED';

/* Paso 3: Crear la Vista */
CREATE OR REPLACE VIEW vw_shows_activos AS
SELECT p.status, m.id, m.movie_title, m.room
FROM public.cine_reservations AS p
INNER JOIN public.cine_shows AS m ON p.show_id = m.id
WHERE p.status = 'RESERVED';

/* Paso 4: Llamar a la Vista */
SELECT * FROM vw_active_orders;