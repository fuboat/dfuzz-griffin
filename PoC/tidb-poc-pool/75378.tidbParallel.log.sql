select  
  subq_0.c1 as c0, 
  subq_0.c5 as c1, 
  ref_0.xxxxxxxx as c2, 
  subq_0.c10 as c3, 
  ref_0.ttt as c4, 
  subq_0.c10 as c5, 
  subq_0.c0 as c6, 
  subq_0.c5 as c7, 
  ref_0.student_id4 as c8, 
  subq_0.c0 as c9, 
  coalesce(ref_0.student_id4,
    subq_0.c6) as c10, 
  ref_0.student_id4 as c11, 
  subq_0.c1 as c12
from 
  students3 as ref_0
    inner join (select  
          ref_2.student_id as c0, 
          97 as c1, 
          ref_3.student_id4 as c2, 
          ref_2.student_id2 as c3, 
          ref_3.ttt as c4, 
          ref_1.student_id3 as c5, 
          ref_2.student_id3 as c6, 
          ref_3.ttt as c7, 
          ref_1.student_id2 as c8, 
          ref_3.ttt as c9, 
          ref_3.ttt as c10
        from 
          students as ref_1
              right join students as ref_2
              on (ref_1.student_id2 ^
-- 726857769
 null)
            left join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
        where ref_2.student_id3 is NULL) as subq_0
    on (subq_0.c5 AND
-- 1057256109
 ref_0.xxxxxxxx)
where EXISTS (
  select  
      subq_0.c4 as c0, 
      subq_0.c3 as c1, 
      subq_0.c10 as c2, 
      ref_0.student_id4 as c3, 
      ref_4.xxxxxxxx as c4, 
      case when ref_5.student_id3 <
-- 240263333
 (select xxxxxxxx from students3)
             then subq_0.c3 else subq_0.c3 end
         as c5
    from 
      students3 as ref_4
        left join students as ref_5
          right join students3 as ref_6
          on (subq_0.c3 is NULL)
        on (ref_4.xxxxxxxx = ref_6.xxxxxxxx )
    where ref_4.xxxxxxxx ||
-- 1910141133
 VALUES
-- 529950122
(
        ref_4.student_id4))