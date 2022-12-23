select  
  subq_0.c4 as c0, 
  ref_6.ttt as c1
from 
  (select  
          ref_5.ttt as c0, 
          ref_0.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_4.student_id4 as c3, 
          ref_1.student_id2 as c4, 
          ref_2.ttt as c5, 
          ref_5.student_id4 as c6, 
          ref_1.student_id3 as c7, 
          ref_5.student_id4 as c8, 
          ref_3.student_id3 as c9, 
          ref_4.xxxxxxxx as c10
        from 
          students as ref_0
              right join students as ref_1
                inner join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.xxxxxxxx LIKE
-- 1368626047
 ref_2.xxxxxxxx)
                on (ref_1.student_id = ref_2.student_id4 )
              on (ref_0.student_id3 = ref_2.student_id4 )
            inner join students3 as ref_4
              inner join students3 as ref_5
              on ((1<>1))
            on (ref_3.student_id3 is not NULL)
        where ref_2.xxxxxxxx >
-- 560243803
 ref_4.xxxxxxxx) as subq_0
    left join students3 as ref_6
      left join (select  
            ref_7.student_id3 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id2 as c2, 
            ref_7.student_id3 as c3
          from 
            students as ref_7
          where (EXISTS (
              select  
                  ref_8.student_id4 as c0, 
                  ref_8.student_id4 as c1
                from 
                  students3 as ref_8
                where ref_8.xxxxxxxx &&
-- 834931474
 ref_8.xxxxxxxx)) 
            or ((select ttt from students3)
                 /
-- 607438234
 (select ttt from students3)
                )) as subq_1
      on (ref_6.student_id4 = subq_1.c0 )
    on ((subq_0.c5 >
-- 396048570
 ref_6.student_id4) 
        and ((subq_0.c5 <>
-- 731252814
 subq_0.c10) 
          and (subq_0.c7 =
-- 1557112847
 subq_0.c0)))
where VALUES
-- 1942587488
(
    subq_0.c0) XOR
-- 675223915
 subq_0.c5