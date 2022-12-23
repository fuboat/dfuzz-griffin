select  
  case when subq_0.c0 &&
-- 1488198049
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c0, 
  case when (subq_0.c0 =
-- 132752878
 (select ttt from students3)
          ) 
      and ((1<>1)) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9, 
  subq_0.c1 as c10
from 
  (select  
        ref_3.ttt as c0, 
        case when ref_4.xxxxxxxx !=
-- 1549955102
 ref_5.xxxxxxxx then ref_2.student_id4 else ref_2.student_id4 end
           as c1, 
        ref_7.student_id3 as c2
      from 
        students3 as ref_0
              right join students3 as ref_1
                inner join students3 as ref_2
                  inner join students3 as ref_3
                  on ((((1=1)) 
                        or (ref_3.xxxxxxxx is not NULL)) 
                      and (ref_2.ttt is NULL))
                on (ref_1.xxxxxxxx >=
-- 446967900
 ref_1.ttt)
              on (ref_0.ttt &&
-- 1488198049
 ref_0.ttt)
            inner join students3 as ref_4
            on (ref_4.ttt %
-- 934215677
 ref_3.xxxxxxxx)
          left join students3 as ref_5
              inner join students as ref_6
              on (ref_5.xxxxxxxx *
-- 997622518
 ref_5.xxxxxxxx)
            inner join students as ref_7
            on (ref_5.xxxxxxxx is not NULL)
          on (ref_6.student_id3 <
-- 1485052825
 ref_4.ttt)
      where EXISTS (
        select  
            ref_8.xxxxxxxx as c0, 
            ref_8.ttt as c1, 
            ref_5.xxxxxxxx as c2, 
            ref_6.student_id3 as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_5.student_id4 as c6
          from 
            students3 as ref_8
          where ref_4.ttt is NULL)) as subq_0
where (subq_0.c2 >
-- 512731902
 AES_DECRYPT
-- 13891849
(
      null,
      case when subq_0.c1 ^
-- 1535887523
 VALUES
-- 614439959
(
            subq_0.c0) then subq_0.c1 else subq_0.c1 end
        )) 
  or (subq_0.c2 &
-- 1297089074
 null)