-- Lokasi file PDF di dalam folder Materi-12 (boleh kosong).
ALTER TABLE materi ADD COLUMN file_pdf VARCHAR(255) NULL AFTER isi;
