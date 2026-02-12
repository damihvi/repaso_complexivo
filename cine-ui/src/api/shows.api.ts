import { http } from "./http";
    
export type Paginated<T> = {
  count: number;
  next: string | null;
  previous: string | null;
  results: T[];
};

export type show = { id: number; movie_title: string,room:string,price: Number,available_seats: Number };

export async function listshowsApi() {
  const { data } = await http.get<Paginated<show>>("/api/shows/");
  return data; // { count, next, previous, results }
}

export async function createshowApi(movie_title: string) {
  const { data } = await http.post<show>("/api/shows/", { movie_title });
  return data;
}

export async function updateshowApi(id: number, movie_title: string) {
  const { data } = await http.put<show>(`/api/shows/${id}/`, { movie_title });
  return data;
}

export async function deleteshowApi(id: number) {
  await http.delete(`/api/shows/${id}/`);
}