select  
  DAYOFYEAR
-- 592128523
(
    coalesce((select student_id from students)
        ,
      FIND_IN_SET
-- 450985070
(
        subq_0.c1,
        (select ttt from students3)
          ))) as c0
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1
        from 
          students3 as ref_0
        where ref_0.ttt OR
-- 200252395
 ref_0.ttt) as subq_0
    right join (select  
          ref_4.ttt as c0
        from 
          students as ref_1
              inner join students as ref_2
              on (((select ttt from students3)
                       !=
-- 1823825828
 ref_1.student_id3) 
                  or ((select ttt from students3)
                       ^
-- 520307084
 null))
            right join students as ref_3
                  right join students3 as ref_4
                  on (ref_3.student_id2 = ref_4.student_id4 )
                left join students3 as ref_5
                on (ref_4.ttt is not NULL)
              left join students as ref_6
              on (ref_5.xxxxxxxx is NULL)
            on ((select xxxxxxxx from students3)
                   >
-- 155632710
 ref_4.ttt)
        where null *
-- 671723872
 ref_4.ttt) as subq_1
    on (subq_0.c0 &&
-- 147893565
 (select xxxxxxxx from students3)
          )
where subq_1.c0 =
-- 1269698377
 case when AES_DECRYPT
-- 767886509
(
        subq_0.c0,
        (select ttt from students3)
          ) |
-- 653278128
 subq_1.c0 then AES_DECRYPT
-- 1583750508
(
      subq_0.c1,
      VALUES
-- 2014444518
(
        subq_1.c0)) else AES_DECRYPT
-- 1583750508
(
      subq_0.c1,
      VALUES
-- 2014444518
(
        subq_1.c0)) end
    