select  
  ref_7.ttt as c0, 
  ref_3.ttt as c1, 
  ref_5.xxxxxxxx as c2, 
  subq_2.c4 as c3, 
  subq_1.c5 as c4, 
  (select student_id from students)
     as c5, 
  ref_5.ttt as c6, 
  coalesce(subq_1.c4,
    ref_2.ttt) as c7, 
  subq_1.c8 as c8, 
  ref_6.student_id3 as c9
from 
  (select  
          13 as c0, 
          (select student_id3 from students)
             as c1, 
          subq_0.c7 as c2, 
          63 as c3, 
          subq_0.c8 as c4, 
          subq_0.c5 as c5, 
          subq_0.c1 as c6, 
          subq_0.c8 as c7, 
          subq_0.c3 as c8, 
          subq_0.c6 as c9, 
          subq_0.c5 as c10, 
          subq_0.c0 as c11
        from 
          (select  
                ref_0.ttt as c0, 
                74 as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.ttt as c3, 
                ref_0.student_id4 as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.ttt as c6, 
                ref_0.student_id4 as c7, 
                ref_0.ttt as c8
              from 
                students3 as ref_0
              where ref_0.ttt LIKE
-- 1870359979
 ref_0.student_id4) as subq_0
        where 51 AND
-- 719713118
 subq_0.c4) as subq_1
    left join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.ttt as c1, 
            (select student_id2 from students)
               as c2, 
            ref_1.ttt as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_1.xxxxxxxx as c5
          from 
            students3 as ref_1
          where (ref_1.student_id4 !=
-- 2093428923
 ref_1.student_id4) 
            or (ref_1.student_id4 <=
-- 2005385391
 ref_1.xxxxxxxx)) as subq_2
      inner join students3 as ref_2
        right join students3 as ref_3
            right join students3 as ref_4
            on (ref_3.ttt = ref_4.ttt )
          left join students3 as ref_5
            right join students as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt <>
-- 417672071
 ref_7.xxxxxxxx)
            on (ref_6.student_id2 MOD
-- 1430304607
 ref_6.student_id)
          on (((1=1)) 
              or ((ref_6.student_id3 &&
-- 601396580
 ref_7.xxxxxxxx) 
                and (ref_7.ttt >=
-- 146092376
 ref_6.student_id2)))
        on ((ref_5.student_id4 !=
-- 2093428923
 ref_7.student_id4) 
            or ((ref_6.student_id3 ||
-- 937010165
 ref_3.xxxxxxxx) 
              or (ref_4.ttt <>
-- 417672071
 ref_2.xxxxxxxx)))
      on (VALUES
-- 123065643
(
            subq_2.c5) &
-- 414930983
 ref_3.ttt)
    on (subq_1.c1 OR
-- 1431399260
 case when ref_5.xxxxxxxx &&
-- 468358023
 subq_1.c7 then subq_1.c4 else subq_1.c4 end
          )
where subq_2.c4 XOR
-- 1201145489
 subq_2.c1