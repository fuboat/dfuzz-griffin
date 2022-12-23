select  
  subq_0.c2 as c0, 
  100 as c1, 
  subq_0.c1 as c2, 
  (select student_id3 from students)
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_0.student_id as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id3 as c2
      from 
        students as ref_0
          right join students as ref_1
          on ((select xxxxxxxx from students3)
                 &&
-- 1255179497
 (select ttt from students3)
                )
      where (((1<>1)) 
          or (EXISTS (
            select  
                3 as c0
              from 
                students as ref_2
              where ref_2.student_id3 MOD
-- 2009726312
 (select xxxxxxxx from students3)
                  ))) 
        or (EXISTS (
          select  
              ref_0.student_id2 as c0, 
              ref_3.student_id4 as c1, 
              ref_0.student_id as c2, 
              ref_3.xxxxxxxx as c3, 
              ref_1.student_id2 as c4, 
              ref_0.student_id as c5, 
              ref_3.ttt as c6, 
              ref_1.student_id3 as c7, 
              ref_3.ttt as c8, 
              ref_3.student_id4 as c9, 
              57 as c10, 
              ref_3.student_id4 as c11, 
              ref_3.student_id4 as c12, 
              ref_3.xxxxxxxx as c13, 
              ref_3.ttt as c14, 
              23 as c15, 
              ref_0.student_id as c16, 
              ref_0.student_id3 as c17, 
              ref_0.student_id as c18, 
              ref_1.student_id2 as c19, 
              ref_0.student_id2 as c20
            from 
              students3 as ref_3
            where EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_4.student_id4 as c1, 
                  ref_4.ttt as c2
                from 
                  students3 as ref_4
                where ref_3.ttt >=
-- 1486222842
 ref_0.student_id2)))) as subq_0
where (select xxxxxxxx from students3)
     ||
-- 1269400346
 coalesce(coalesce((select ttt from students3)
        ,
      case when (select xxxxxxxx from students3)
             <
-- 87755422
 (select xxxxxxxx from students3)
             then VALUES
-- 1517358825
(
          subq_0.c2) else VALUES
-- 1517358825
(
          subq_0.c2) end
        ),
    MAKE_SET
-- 220282619
(
      case when subq_0.c0 is not NULL then case when null &&
-- 160051528
 (select xxxxxxxx from students3)
               then SHA
-- 879683501
(
            (select ttt from students3)
              ) else SHA
-- 879683501
(
            (select ttt from students3)
              ) end
           else case when null &&
-- 160051528
 (select xxxxxxxx from students3)
               then SHA
-- 879683501
(
            (select ttt from students3)
              ) else SHA
-- 879683501
(
            (select ttt from students3)
              ) end
           end
        ,
      null))