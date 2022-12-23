select  
  ref_5.student_id2 as c0, 
  nullif(ref_10.student_id4,
    ref_6.student_id3) as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  (select ttt from students3)
     as c4, 
  ref_16.student_id4 as c5, 
  ref_12.xxxxxxxx as c6
from 
  (select  
                ref_0.student_id4 as c0, 
                (select student_id from students)
                   as c1
              from 
                students3 as ref_0
              where ref_0.student_id4 MOD
-- 1897561770
 ref_0.xxxxxxxx) as subq_0
          left join students as ref_1
            inner join students as ref_2
              left join students as ref_3
              on (44 =
-- 647336451
 (select ttt from students3)
                    )
            on (ref_2.student_id3 is NULL)
          on (ref_2.student_id3 ||
-- 276120047
 (select xxxxxxxx from students3)
                )
        inner join students as ref_4
        on ((select ttt from students3)
               &
-- 983262489
 null)
      inner join students as ref_5
      on (ref_2.student_id2 is not NULL)
    left join students as ref_6
              right join students as ref_7
                inner join students as ref_8
                on ((select ttt from students3)
                       &&
-- 2024890075
 null)
              on (((ref_8.student_id2 is NULL) 
                    or ((select xxxxxxxx from students3)
                         ^
-- 1320295809
 ref_7.student_id)) 
                  and (ref_8.student_id2 is not NULL))
            left join students3 as ref_9
            on ((((1=1)) 
                  and ((1<>1))) 
                and ((1=1)))
          right join students3 as ref_10
            right join students3 as ref_11
              inner join students3 as ref_12
                right join students3 as ref_13
                  inner join students3 as ref_14
                  on ((ref_14.xxxxxxxx ^
-- 1320295809
 ref_14.student_id4) 
                      or (ref_14.xxxxxxxx <
-- 898073077
 ref_14.student_id4))
                on (ref_13.xxxxxxxx is not NULL)
              on ((ref_12.student_id4 &
-- 125787401
 ref_12.student_id4) 
                  and ((1<>1)))
            on ((ref_10.student_id4 <=
-- 674206062
 ref_10.student_id4) 
                and (ref_14.student_id4 is not NULL))
          on (ref_6.student_id2 is NULL)
        inner join students3 as ref_15
        on (ref_11.student_id4 |
-- 2038661606
 ref_10.ttt)
      inner join students3 as ref_16
        inner join (select  
              ref_17.student_id3 as c0, 
              ref_17.student_id as c1, 
              ref_17.student_id2 as c2, 
              ref_17.student_id3 as c3, 
              ref_17.student_id2 as c4, 
              ref_17.student_id as c5, 
              ref_17.student_id as c6, 
              ref_17.student_id2 as c7
            from 
              students as ref_17
            where null *
-- 838095899
 (select ttt from students3)
                ) as subq_1
        on (subq_1.c7 OR
-- 660231636
 ref_16.ttt)
      on (ref_15.ttt OR
-- 1532458454
 ref_11.xxxxxxxx)
    on (ref_5.student_id3 %
-- 2131871222
 ref_12.xxxxxxxx)
where VALUES
-- 205433364
(
    ref_13.ttt) <
-- 1213240857
 case when ref_9.student_id4 is NULL then ref_11.xxxxxxxx else ref_11.xxxxxxxx end
    