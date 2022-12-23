select  
  subq_0.c0 as c0, 
  case when (subq_0.c0 <
-- 1713322078
 AES_DECRYPT
-- 294481701
(
          subq_0.c0,
          (select ttt from students3)
            )) 
      or (EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1, 
            ref_5.xxxxxxxx as c2
          from 
            students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.xxxxxxxx *
-- 2018234280
 ref_4.student_id4)
          where ref_5.xxxxxxxx <>
-- 1254529121
 ref_4.xxxxxxxx)) then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (((ref_0.student_id4 <>
-- 1994633576
 ref_0.ttt) 
                    and ((select ttt from students3)
                         |
-- 2094725045
 (select student_id from students)
                        )) 
                  or ((ref_0.ttt OR
-- 1920649264
 ref_0.xxxxxxxx) 
                    or (null &&
-- 1326901557
 ref_1.ttt)))
            inner join students3 as ref_2
            on ((ref_0.ttt &
-- 1167167848
 ref_1.xxxxxxxx) 
                or (ref_1.student_id4 ||
-- 603417957
 ref_0.xxxxxxxx))
          right join students3 as ref_3
          on (ref_1.ttt is NULL)
      where ((ref_3.student_id4 XOR
-- 1195141128
 ref_3.student_id4) 
          or (ref_2.ttt ^
-- 1916946226
 ref_1.student_id4)) 
        or (ref_3.student_id4 >=
-- 1681778518
 VALUES
-- 653399706
(
            ref_0.ttt))) as subq_0
where (UPPER
-- 987379932
(
      null) <=
-- 2104329984
 case when subq_0.c0 OR
-- 206479155
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
      ) 
  and ((select ttt from students3)
       |
-- 2094725045
 case when case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           XOR
-- 1318512524
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
      )