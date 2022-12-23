select  
  subq_0.c0 as c0, 
  (select ttt from students3)
     as c1, 
  AES_ENCRYPT
-- 344211799
(
    (select ttt from students3)
      ,
    subq_0.c1) as c2, 
  64 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_0.ttt as c0, 
        (select student_id3 from students)
           as c1
      from 
        students3 as ref_0
              right join students3 as ref_1
              on (ref_1.xxxxxxxx !=
-- 1809908775
 ref_1.xxxxxxxx)
            inner join students as ref_2
            on (ref_1.xxxxxxxx ||
-- 819584238
 ref_2.student_id2)
          left join students3 as ref_3
          on (ref_1.ttt OR
-- 1771503883
 ref_2.student_id)
      where (ref_1.student_id4 LIKE
-- 662177809
 ref_1.ttt) 
        or (ref_0.xxxxxxxx LIKE
-- 932074308
 ref_3.ttt)) as subq_0
where (subq_0.c0 ||
-- 938613851
 VALUES
-- 713512714
(
      subq_0.c0)) 
  and ((EXISTS (
      select  
          ref_4.student_id4 as c0, 
          subq_0.c0 as c1, 
          case when (subq_0.c1 is NULL) 
              or (ref_4.xxxxxxxx |
-- 932884083
 subq_0.c0) then ref_4.student_id4 else ref_4.student_id4 end
             as c2, 
          subq_0.c1 as c3
        from 
          students3 as ref_4
        where ref_4.student_id4 !=
-- 865529339
 subq_0.c1)) 
    or ((select student_id from students)
         >
-- 1384011079
 70))