select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id3 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3
      from 
        students as ref_0
          left join (select  
                ref_1.ttt as c0
              from 
                students3 as ref_1
              where EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_1.ttt as c1, 
                    ref_2.student_id4 as c2, 
                    (select xxxxxxxx from students3)
                       as c3, 
                    ref_2.xxxxxxxx as c4, 
                    ref_2.xxxxxxxx as c5, 
                    ref_2.student_id4 as c6, 
                    ref_1.xxxxxxxx as c7, 
                    ref_1.ttt as c8, 
                    ref_2.student_id4 as c9, 
                    ref_2.ttt as c10
                  from 
                    students3 as ref_2
                  where (1=1))) as subq_0
          on (null AND
-- 202236076
 subq_0.c0)
      where ref_0.student_id2 is not NULL) as subq_1
where case when (select xxxxxxxx from students3)
         XOR
-- 394865224
 case when subq_1.c0 <=
-- 966482116
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
         then case when subq_1.c1 is not NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when subq_1.c1 is not NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     MOD
-- 698498295
 case when subq_1.c3 is not NULL then case when VALUES
-- 1137666726
(
          subq_1.c0) <
-- 1090313984
 subq_1.c3 then coalesce((select xxxxxxxx from students3)
          ,
        nullif((select xxxxxxxx from students3)
            ,
          null)) else coalesce((select xxxxxxxx from students3)
          ,
        nullif((select xxxxxxxx from students3)
            ,
          null)) end
       else case when VALUES
-- 1137666726
(
          subq_1.c0) <
-- 1090313984
 subq_1.c3 then coalesce((select xxxxxxxx from students3)
          ,
        nullif((select xxxxxxxx from students3)
            ,
          null)) else coalesce((select xxxxxxxx from students3)
          ,
        nullif((select xxxxxxxx from students3)
            ,
          null)) end
       end
    