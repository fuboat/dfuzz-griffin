select  
  subq_0.c0 as c0, 
  subq_1.c1 as c1, 
  case when case when ((1=1)) 
          and ((select student_id4 from students3)
               is not NULL) then (select ttt from students3)
           else (select ttt from students3)
           end
         !=
-- 596516649
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
     as c2, 
  subq_1.c1 as c3, 
  case when null XOR
-- 1025125849
 (select ttt from students3)
         then subq_1.c1 else subq_1.c1 end
     as c4, 
  subq_0.c0 as c5, 
  subq_1.c0 as c6
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.ttt *
-- 112805732
 ref_0.ttt) as subq_0
    right join (select  
          ref_1.xxxxxxxx as c0, 
          66 as c1
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx is NULL) as subq_1
    on ((1<>1))
where case when COALESCE
-- 1845636353
(
        subq_0.c1,
        (select ttt from students3)
          ) /
-- 1067854538
 UUID_TO_BIN
-- 927535811
(
        (select ttt from students3)
          ) then (select ttt from students3)
       else (select ttt from students3)
       end
     >=
-- 282828202
 VALUES
-- 1594643385
(
    subq_0.c1)