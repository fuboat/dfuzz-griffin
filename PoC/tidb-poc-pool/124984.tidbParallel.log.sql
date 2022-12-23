select  
  coalesce(80,
    ref_5.student_id2) as c0, 
  coalesce(ref_6.student_id2,
    ref_4.student_id3) as c1, 
  ref_3.student_id as c2, 
  case when (null ||
-- 1133192250
 subq_0.c5) 
      or (subq_0.c5 *
-- 1707212320
 subq_0.c2) then nullif(subq_0.c0,
      ref_7.student_id2) else nullif(subq_0.c0,
      ref_7.student_id2) end
     as c3, 
  subq_0.c0 as c4, 
  (select student_id3 from students)
     as c5, 
  ref_0.student_id as c6, 
  ref_0.student_id2 as c7, 
  ref_5.student_id as c8, 
  58 as c9
from 
  students as ref_0
    right join students as ref_1
            left join students as ref_2
            on ((((null AND
-- 1959576403
 83) 
                    or ((1<>1))) 
                  or ((1=1))) 
                or (ref_1.student_id2 is not NULL))
          left join students as ref_3
                  inner join students as ref_4
                  on (((select xxxxxxxx from students3)
                           *
-- 270178962
 (select xxxxxxxx from students3)
                          ) 
                      and ((select ttt from students3)
                           XOR
-- 348980849
 null))
                inner join students as ref_5
                on (((select xxxxxxxx from students3)
                         AND
-- 425570781
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_4.student_id2 ^
-- 820791421
 (select ttt from students3)
                        ))
              inner join students as ref_6
              on ((1<>1))
            left join students as ref_7
            on ((1<>1))
          on ((1=1))
        right join students as ref_8
        on ((select xxxxxxxx from students3)
               <
-- 613692766
 (select ttt from students3)
              )
      inner join (select  
            ref_9.student_id as c0, 
            ref_9.student_id3 as c1, 
            ref_11.student_id4 as c2, 
            ref_12.student_id as c3, 
            ref_10.xxxxxxxx as c4, 
            (select xxxxxxxx from students3)
               as c5
          from 
            students as ref_9
                  left join students3 as ref_10
                  on (ref_9.student_id2 = ref_10.student_id4 )
                left join students3 as ref_11
                on (ref_11.xxxxxxxx *
-- 105651997
 ref_11.ttt)
              inner join students as ref_12
              on (ref_10.ttt >=
-- 1482635233
 ref_12.student_id3)
          where ref_9.student_id3 is NULL) as subq_0
      on (subq_0.c5 OR
-- 512518694
 (select ttt from students3)
            )
    on (subq_0.c4 MOD
-- 1202327684
 null)
where (nullif(coalesce(right
-- 1465703329
(
          ref_8.student_id3,
          ref_1.student_id),
        case when (select ttt from students3)
               =
-- 1629099586
 1 then (select ttt from students3)
             else (select ttt from students3)
             end
          ),
      VALUES
-- 577809015
(
        subq_0.c1)) <=
-- 46865473
 ref_0.student_id3) 
  or (ref_3.student_id3 &&
-- 1772169923
 SUBTIME
-- 1199688309
(
      (select xxxxxxxx from students3)
        ,
      case when ref_8.student_id2 is not NULL then BIN_TO_UUID
-- 1934561468
(
          case when (subq_0.c2 is not NULL) 
              and (((1<>1)) 
                or (ref_7.student_id3 is not NULL)) then null else null end
            ,
          subq_0.c5) else BIN_TO_UUID
-- 1934561468
(
          case when (subq_0.c2 is not NULL) 
              and (((1<>1)) 
                or (ref_7.student_id3 is not NULL)) then null else null end
            ,
          subq_0.c5) end
        ))