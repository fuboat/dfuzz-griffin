select  
  ascii
-- 746779037
(
    md5
-- 371752385
(
      subq_0.c6)) as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_0.xxxxxxxx as c2, 
  subq_0.c1 as c3, 
  subq_0.c4 as c4, 
  subq_0.c4 as c5, 
  subq_0.c0 as c6, 
  ref_0.xxxxxxxx as c7, 
  ref_0.ttt as c8, 
  subq_0.c0 as c9, 
  subq_0.c4 as c10, 
  subq_0.c1 as c11
from 
  students3 as ref_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          case when ref_1.xxxxxxxx is NULL then ref_1.ttt else ref_1.ttt end
             as c1, 
          ref_1.ttt as c2, 
          ref_1.ttt as c3, 
          ref_1.ttt as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.ttt as c6
        from 
          students3 as ref_1
        where ref_1.student_id4 >
-- 1333303590
 ref_1.ttt) as subq_0
    on ((ref_0.student_id4 <=
-- 1284614710
 ref_0.student_id4) 
        and (EXISTS (
          select  
              ref_3.ttt as c0
            from 
              students3 as ref_2
                inner join students3 as ref_3
                on ((1=1))
            where EXISTS (
              select  
                  98 as c0, 
                  28 as c1, 
                  ref_2.ttt as c2, 
                  88 as c3, 
                  ref_2.ttt as c4, 
                  ref_2.ttt as c5, 
                  ref_4.ttt as c6
                from 
                  students3 as ref_4
                where ref_3.student_id4 is not NULL))))
where VALUES
-- 833263497
(
    ref_0.student_id4) XOR
-- 1722900352
 nullif(subq_0.c3,
    subq_0.c3)