import type { ImageMetadata } from 'astro';

import sikkim_menmecho_lake from '../assets/photos/sikkim_menmecho_lake.jpg';
import chitkul from '../assets/photos/chitkul.jpg';
import leh_city_evening from '../assets/photos/leh_city_evening.jpg';
import leh_palace_prayer_flags from '../assets/photos/leh_palace_prayer_flags.jpg';

export interface Photo {
  src: ImageMetadata;
  title: string;
  location: string;
  alt: string;
}

/**
 * All photos shown on the /photos page (and the home-page preview).
 *
 * To add a photo:
 *   1. Drop the .jpg into src/assets/photos/
 *   2. Import it at the top of this file
 *   3. Add an entry below with a short title, the location, and an alt description
 *
 * Target: 10–15 photos total. Only 4 are in here so far — add the rest as you pick them.
 */
export const photos: Photo[] = [
  {
    src: sikkim_menmecho_lake,
    title: 'Menmecho Lake',
    location: 'Sikkim',
    alt: 'Menmecho Lake, Sikkim',
  },
  {
    src: chitkul,
    title: 'Chitkul',
    location: 'Himachal Pradesh',
    alt: 'Chitkul, Himachal Pradesh',
  },
  {
    src: leh_city_evening,
    title: 'Leh, at evening',
    location: 'Ladakh',
    alt: 'An evening in Leh city',
  },
  {
    src: leh_palace_prayer_flags,
    title: 'Prayer flags',
    location: 'Leh Palace',
    alt: 'Prayer flags above Leh Palace',
  },
];

// Photos used for the 2-up preview on the home page (first N of the list).
export const previewPhotos = photos.slice(0, 4);