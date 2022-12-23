select  
  coalesce(ref_0.student_id3,
    ref_0.student_id) as c0, 
  subq_0.c0 as c1, 
  ref_0.student_id as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  nullif(ref_0.student_id,
    (select student_id from students)
      ) as c6, 
  ref_0.student_id3 as c7, 
  subq_0.c0 as c8, 
  ref_0.student_id2 as c9
from 
  students as ref_0
    left join (select  
          acos
-- 160245820
(
            ref_3.ttt) as c0, 
          (select ttt from students3)
             as c1
        from 
          students3 as ref_1
              right join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.student_id4 = ref_3.student_id4 )
              on ((ref_2.ttt >=
-- 1676902021
 ref_1.student_id4) 
                  or (ref_1.ttt /
-- 1960709859
 ref_2.ttt))
            left join students as ref_4
            on (ref_3.xxxxxxxx %
-- 1632621729
 null)
        where ref_3.ttt !=
-- 1804289383
 ref_1.ttt) as subq_0
    on (ref_0.student_id2 >
-- 726371155
 subq_0.c0)
where subq_0.c1 <=
-- 1590079444
 case when (subq_0.c0 is not NULL) 
      or (((1<>1)) 
        or (ref_0.student_id2 is not NULL)) then VALUES
-- 1118520168
(
      ref_0.student_id3) else VALUES
-- 1118520168
(
      ref_0.student_id3) end
    