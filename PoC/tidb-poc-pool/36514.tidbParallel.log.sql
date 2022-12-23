select  
  ref_0.ttt as c0, 
  ref_0.student_id4 as c1, 
  subq_2.c0 as c2, 
  subq_2.c0 as c3, 
  case when subq_2.c5 |
-- 755337121
 subq_0.c7 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c4, 
  (select student_id3 from students)
     as c5
from 
  students3 as ref_0
      inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            39 as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id2 as c4, 
            ref_3.xxxxxxxx as c5, 
            ref_2.ttt as c6, 
            ref_1.student_id as c7
          from 
            students as ref_1
              left join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.xxxxxxxx MOD
-- 1015399722
 ref_3.student_id4)
              on (ref_1.student_id2 = ref_3.student_id4 )
          where ref_3.ttt >
-- 627154520
 (select ttt from students3)
              ) as subq_0
      on (ref_0.ttt = subq_0.c6 )
    right join (select  
          subq_1.c4 as c0, 
          subq_1.c4 as c1, 
          subq_1.c0 as c2, 
          subq_1.c6 as c3, 
          subq_1.c5 as c4, 
          subq_1.c2 as c5
        from 
          (select  
                ref_4.student_id3 as c0, 
                ref_4.student_id as c1, 
                ref_4.student_id as c2, 
                (select ttt from students3)
                   as c3, 
                ref_4.student_id3 as c4, 
                ref_4.student_id2 as c5, 
                ref_4.student_id as c6, 
                ref_4.student_id as c7, 
                45 as c8
              from 
                students as ref_4
              where ref_4.student_id is not NULL) as subq_1
        where subq_1.c3 MOD
-- 1870988342
 subq_1.c0) as subq_2
    on (((subq_2.c0 is not NULL) 
          and ((1=1))) 
        and (subq_2.c0 =
-- 1874847582
 ref_0.xxxxxxxx))
where VALUES
-- 1058133795
(
    subq_0.c5) <>
-- 1567617845
 subq_0.c0