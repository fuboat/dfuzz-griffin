select  
  ref_1.student_id as c0, 
  case when EXISTS (
      select  
          ref_5.ttt as c0
        from 
          students3 as ref_5
        where (select student_id from students)
             is not NULL) then subq_1.c1 else subq_1.c1 end
     as c1, 
  subq_2.c8 as c2, 
  (select student_id3 from students)
     as c3, 
  subq_0.c0 as c4, 
  subq_1.c3 as c5, 
  SHA2
-- 347788837
(
    subq_2.c13,
    subq_2.c9) as c6, 
  subq_1.c0 as c7, 
  case when subq_2.c11 is not NULL then subq_1.c3 else subq_1.c3 end
     as c8
from 
  (select  
          13 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx &&
-- 1255179497
 ref_0.ttt) as subq_0
    right join students as ref_1
        inner join (select distinct 
              ref_2.xxxxxxxx as c0, 
              ref_2.student_id4 as c1, 
              ref_2.student_id4 as c2, 
              ref_2.student_id4 as c3
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx is not NULL) as subq_1
        on ((1<>1))
      left join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.ttt as c2, 
            ref_3.student_id4 as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_3.ttt as c5, 
            ref_3.xxxxxxxx as c6, 
            ref_3.xxxxxxxx as c7, 
            ref_3.xxxxxxxx as c8, 
            ref_3.ttt as c9, 
            ref_3.xxxxxxxx as c10, 
            ref_3.student_id4 as c11, 
            (select student_id2 from students)
               as c12, 
            ref_3.ttt as c13, 
            ref_3.ttt as c14
          from 
            students3 as ref_3
          where (ref_3.ttt is NULL) 
            or (EXISTS (
              select  
                  ref_3.student_id4 as c0, 
                  ref_4.student_id3 as c1, 
                  ref_4.student_id as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_3.ttt as c4, 
                  (select student_id2 from students)
                     as c5, 
                  (select student_id from students)
                     as c6, 
                  ref_3.ttt as c7, 
                  ref_4.student_id3 as c8, 
                  ref_4.student_id as c9, 
                  ref_3.xxxxxxxx as c10, 
                  ref_3.xxxxxxxx as c11, 
                  ref_4.student_id as c12
                from 
                  students as ref_4
                where (select student_id4 from students3)
                     >
-- 292218004
 null))) as subq_2
      on (subq_1.c2 = subq_2.c3 )
    on (subq_2.c2 <
-- 1359512183
 70)
where subq_2.c11 <
-- 6939507
 case when ((select student_id from students)
           &&
-- 221558440
 subq_2.c14) 
      and (subq_2.c8 OR
-- 126107205
 subq_2.c7) then VALUES
-- 962564682
(
      subq_2.c3) else VALUES
-- 962564682
(
      subq_2.c3) end
    