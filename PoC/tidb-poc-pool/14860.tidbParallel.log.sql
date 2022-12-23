select  
  ref_5.student_id as c0, 
  case when CHARSET
-- 2086963638
(
        subq_2.c0) &&
-- 1947346619
 subq_0.c6 then ref_5.student_id2 else ref_5.student_id2 end
     as c1, 
  subq_0.c0 as c2, 
  subq_2.c1 as c3
from 
  (select  
          ref_1.ttt as c0, 
          ref_0.student_id3 as c1, 
          nullif(ref_0.student_id2,
            ref_0.student_id3) as c2, 
          coalesce(ref_0.student_id,
            ref_0.student_id) as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.student_id4 as c5, 
          ref_1.ttt as c6, 
          ref_1.ttt as c7, 
          ref_1.ttt as c8
        from 
          students as ref_0
            left join students3 as ref_1
            on ((ref_1.xxxxxxxx XOR
-- 2039723618
 ref_1.ttt) 
                or ((ref_0.student_id <
-- 2027907669
 ref_0.student_id2) 
                  and (ref_1.xxxxxxxx <>
-- 298625210
 ref_1.xxxxxxxx)))
        where ref_1.ttt <>
-- 2058657199
 ref_1.ttt) as subq_0
    left join (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id as c2
          from 
            students as ref_2
          where (select student_id from students)
               %
-- 137806862
 null) as subq_1
      right join students3 as ref_3
            inner join students as ref_4
            on (ref_3.xxxxxxxx *
-- 1275373743
 ref_3.xxxxxxxx)
          inner join students as ref_5
          on (ref_3.ttt *
-- 1120048829
 ref_3.ttt)
        inner join (select  
              ref_6.xxxxxxxx as c0, 
              34 as c1
            from 
              students3 as ref_6
            where EXISTS (
              select  
                  ref_6.student_id4 as c0, 
                  ref_6.xxxxxxxx as c1, 
                  86 as c2
                from 
                  students as ref_7
                where ref_6.xxxxxxxx <>
-- 625032172
 ref_7.student_id)) as subq_2
        on (ref_5.student_id3 >=
-- 1280321648
 subq_2.c0)
      on (subq_2.c0 is not NULL)
    on ((ref_3.ttt MOD
-- 1450956042
 subq_0.c3) 
        or (subq_0.c0 ||
-- 629593614
 ref_4.student_id3))
where VALUES
-- 280707300
(
    subq_0.c0) /
-- 1139901474
 subq_2.c0