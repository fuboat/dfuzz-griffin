select  
  subq_0.c2 as c0, 
  subq_1.c4 as c1, 
  subq_1.c2 as c2, 
  subq_1.c2 as c3, 
  subq_0.c1 as c4, 
  subq_0.c4 as c5, 
  22 as c6
from 
  (select  
          ref_0.student_id3 as c0, 
          (select ttt from students3)
             as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_0.student_id3 as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.ttt as c5
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id3 is not NULL)
        where null ^
-- 2038661606
 ref_1.xxxxxxxx) as subq_0
    left join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id2 as c4
          from 
            students as ref_2
          where (ref_2.student_id LIKE
-- 5814191
 null) 
            and (EXISTS (
              select  
                  ref_3.ttt as c0
                from 
                  students3 as ref_3
                where ((ref_3.xxxxxxxx %
-- 1336601282
 (select xxxxxxxx from students3)
                        ) 
                    and ((ref_3.student_id4 >
-- 621795933
 ref_3.ttt) 
                      or ((select ttt from students3)
                           &&
-- 180452320
 ref_3.xxxxxxxx))) 
                  or (ref_3.xxxxxxxx =
-- 762304962
 ref_2.student_id3)))) as subq_1
      inner join students as ref_4
      on ((select student_id from students)
             =
-- 2088606287
 subq_1.c2)
    on (subq_0.c0 |
-- 408461159
 subq_0.c1)
where subq_0.c5 >
-- 416292561
 case when case when (subq_0.c1 >=
-- 1587504579
 ref_4.student_id) 
          or (ref_4.student_id3 AND
-- 1024583019
 subq_0.c2) then subq_1.c2 else subq_1.c2 end
         &&
-- 472112824
 subq_0.c5 then VALUES
-- 1962847194
(
      subq_0.c2) else VALUES
-- 1962847194
(
      subq_0.c2) end
    