select  
  subq_2.c6 as c0, 
  subq_0.c1 as c1, 
  subq_2.c4 as c2, 
  subq_2.c5 as c3, 
  subq_0.c2 as c4, 
  subq_2.c10 as c5, 
  subq_0.c1 as c6, 
  subq_2.c10 as c7, 
  subq_2.c9 as c8, 
  subq_2.c9 as c9, 
  case when subq_0.c1 <>
-- 298625210
 (select xxxxxxxx from students3)
         then subq_2.c0 else subq_2.c0 end
     as c10, 
  subq_2.c0 as c11, 
  subq_2.c7 as c12, 
  subq_0.c1 as c13
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx <>
-- 1057418418
 ref_0.ttt) 
          and (ref_0.xxxxxxxx ^
-- 1905241081
 ref_0.ttt)) as subq_0
    right join (select  
          79 as c0, 
          subq_1.c4 as c1, 
          (select student_id3 from students)
             as c2, 
          subq_1.c1 as c3, 
          subq_1.c4 as c4, 
          subq_1.c4 as c5, 
          subq_1.c2 as c6, 
          72 as c7, 
          67 as c8, 
          subq_1.c2 as c9, 
          subq_1.c0 as c10, 
          subq_1.c5 as c11, 
          subq_1.c0 as c12
        from 
          (select  
                ref_1.ttt as c0, 
                ref_1.ttt as c1, 
                ref_1.ttt as c2, 
                ref_1.ttt as c3, 
                ref_1.ttt as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.ttt as c6, 
                ref_1.student_id4 as c7
              from 
                students3 as ref_1
              where (ref_1.ttt AND
-- 78012497
 ref_1.ttt) 
                and ((((ref_1.student_id4 is not NULL) 
                      and (ref_1.student_id4 &
-- 1889947178
 ref_1.ttt)) 
                    or ((1<>1))) 
                  or (ref_1.student_id4 *
-- 1760243555
 ref_1.student_id4))) as subq_1
        where (subq_1.c5 is not NULL) 
          and (EXISTS (
            select  
                (select student_id from students)
                   as c0
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx >=
-- 1886086990
 subq_1.c5))) as subq_2
    on (subq_0.c1 = subq_2.c11 )
where (subq_2.c12 !=
-- 596516649
 subq_2.c11) 
  or (subq_0.c2 !=
-- 783368690
 VALUES
-- 662536258
(
      subq_2.c0))