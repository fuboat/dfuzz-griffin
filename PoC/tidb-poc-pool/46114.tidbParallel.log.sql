select  
  subq_0.c0 as c0, 
  case when EXISTS (
      select  
          ref_5.ttt as c0, 
          (select ttt from students3)
             as c1, 
          94 as c2, 
          subq_0.c0 as c3, 
          ref_5.xxxxxxxx as c4
        from 
          students3 as ref_5
        where subq_0.c0 is NULL) then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_0.student_id4 = ref_1.student_id4 )
          right join students as ref_2
              left join students3 as ref_3
              on ((1<>1))
            inner join students as ref_4
            on (ref_3.ttt &&
-- 1330573317
 ref_3.ttt)
          on (ref_3.xxxxxxxx >=
-- 364319529
 ref_0.ttt)
      where (ref_1.xxxxxxxx MOD
-- 1857756970
 null) 
        or (((1=1)) 
          or ((1<>1)))) as subq_0
where (case when null ||
-- 1124311574
 case when ((subq_0.c0 is NULL) 
              or ((select ttt from students3)
                   XOR
-- 993967637
 66)) 
            and (EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_6.student_id2 as c1
                from 
                  students as ref_6
                where ref_6.student_id2 is not NULL)) then 63 else 63 end
           then VALUES
-- 883401305
(
        subq_0.c0) else VALUES
-- 883401305
(
        subq_0.c0) end
       |
-- 1338299904
 case when subq_0.c0 is NULL then (select student_id from students)
         else (select student_id from students)
         end
      ) 
  and ((1=1))