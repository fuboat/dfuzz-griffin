select  
  (select student_id3 from students)
     as c0, 
  case when ref_0.xxxxxxxx <>
-- 849576891
 subq_0.c9 then subq_0.c2 else subq_0.c2 end
     as c1, 
  61 as c2, 
  subq_0.c9 as c3, 
  subq_0.c4 as c4, 
  subq_0.c0 as c5, 
  ref_0.xxxxxxxx as c6, 
  subq_0.c6 as c7, 
  subq_0.c3 as c8, 
  ref_0.student_id4 as c9
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id as c0, 
          ref_1.student_id3 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_1.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          coalesce(ref_3.student_id3,
            ref_3.student_id3) as c7, 
          ref_2.student_id2 as c8, 
          ref_2.student_id2 as c9
        from 
          students as ref_1
              inner join students as ref_2
              on ((select xxxxxxxx from students3)
                     <
-- 446816209
 ref_2.student_id2)
            left join students as ref_3
            on ((1<>1))
        where EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_3.student_id3 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id2 as c3, 
              ref_3.student_id as c4
            from 
              students as ref_4
            where (select student_id4 from students3)
                 MOD
-- 1895836978
 ref_4.student_id)) as subq_0
    on (ref_0.xxxxxxxx is NULL)
where (ref_0.ttt &&
-- 719055911
 ref_0.ttt) 
  or (((((1<>1)) 
        and (((EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  (select student_id2 from students)
                     as c1, 
                  subq_0.c4 as c2
                from 
                  students3 as ref_5
                where subq_0.c2 &
-- 1869164005
 ref_5.xxxxxxxx)) 
            or ((subq_0.c4 <=
-- 239427342
 ref_0.ttt) 
              or ((1=1)))) 
          or ((1=1)))) 
      and ((1<>1))) 
    or (VALUES
-- 919040150
(
        ref_0.student_id4) <>
-- 868161743
 ref_0.ttt))