select  
  40 as c0, 
  case when case when (subq_0.c0 <
-- 889023311
 null) 
          and ((subq_0.c0 /
-- 1909002904
 ref_3.student_id3) 
            or ((select ttt from students3)
                 MOD
-- 1941690360
 null)) then ref_3.student_id else ref_3.student_id end
         AND
-- 861543921
 null then coalesce(ref_3.student_id3,
      ref_0.student_id) else coalesce(ref_3.student_id3,
      ref_0.student_id) end
     as c1, 
  subq_1.c0 as c2, 
  ref_3.student_id2 as c3, 
  subq_1.c0 as c4, 
  ref_0.student_id as c5, 
  (select student_id from students)
     as c6
from 
  students as ref_0
    right join (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
          where ref_1.xxxxxxxx <>
-- 1799878206
 ref_1.xxxxxxxx) as subq_0
      inner join students as ref_3
        left join (select  
              ref_4.student_id4 as c0
            from 
              students3 as ref_4
            where ((ref_4.ttt <=
-- 745425661
 ref_4.ttt) 
                and (ref_4.student_id4 MOD
-- 2009726312
 ref_4.xxxxxxxx)) 
              or (ref_4.xxxxxxxx AND
-- 1498617647
 ref_4.xxxxxxxx)) as subq_1
        on (ref_3.student_id3 XOR
-- 2039723618
 subq_1.c0)
      on (null |
-- 937558955
 ref_3.student_id3)
    on ((ref_3.student_id3 <
-- 722308542
 ref_3.student_id) 
        and (null ||
-- 1502781486
 subq_0.c0))
where case when VALUES
-- 1942739003
(
        subq_0.c0) <>
-- 1799878206
 subq_0.c0 then (select ttt from students3)
       else (select ttt from students3)
       end
     ||
-- 76593093
 ref_0.student_id3