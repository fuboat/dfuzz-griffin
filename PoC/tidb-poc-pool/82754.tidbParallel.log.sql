select  
  ref_10.ttt as c0, 
  ref_13.student_id as c1, 
  ref_3.ttt as c2, 
  ref_0.student_id3 as c3, 
  subq_0.c20 as c4, 
  ref_16.xxxxxxxx as c5, 
  subq_3.c3 as c6, 
  ref_17.ttt as c7, 
  ref_12.student_id4 as c8, 
  ref_11.student_id as c9, 
  case when null %
-- 135497281
 ref_17.ttt then ref_10.xxxxxxxx else ref_10.xxxxxxxx end
     as c10, 
  (select student_id2 from students)
     as c11, 
  ref_18.student_id as c12, 
  ref_16.xxxxxxxx as c13, 
  ref_17.student_id4 as c14, 
  (select student_id4 from students3)
     as c15, 
  ref_18.student_id2 as c16, 
  case when subq_2.c1 XOR
-- 2037770478
 ref_3.xxxxxxxx then ref_2.student_id else ref_2.student_id end
     as c17, 
  ref_2.student_id2 as c18, 
  ref_18.student_id as c19, 
  case when subq_0.c5 &&
-- 1255179497
 ref_18.student_id then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
     as c20, 
  ref_12.xxxxxxxx as c21, 
  (select student_id4 from students3)
     as c22, 
  ref_18.student_id3 as c23, 
  ref_10.xxxxxxxx as c24
from 
  students as ref_0
      left join (select  
              ref_1.ttt as c0, 
              22 as c1, 
              ref_1.xxxxxxxx as c2, 
              87 as c3, 
              (select student_id2 from students)
                 as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_1.student_id4 as c6, 
              ref_1.ttt as c7, 
              ref_1.ttt as c8, 
              ref_1.ttt as c9, 
              ref_1.student_id4 as c10, 
              ref_1.student_id4 as c11, 
              ref_1.student_id4 as c12, 
              ref_1.xxxxxxxx as c13, 
              ref_1.xxxxxxxx as c14, 
              ref_1.student_id4 as c15, 
              ref_1.ttt as c16, 
              ref_1.student_id4 as c17, 
              (select student_id2 from students)
                 as c18, 
              (select ttt from students3)
                 as c19, 
              ref_1.student_id4 as c20, 
              ref_1.student_id4 as c21, 
              ref_1.xxxxxxxx as c22
            from 
              students3 as ref_1
            where ref_1.ttt >
-- 1414647625
 ref_1.ttt) as subq_0
        inner join students as ref_2
            inner join students3 as ref_3
            on ((ref_3.student_id4 %
-- 184803526
 ref_2.student_id2) 
                or ((1<>1)))
          inner join (select  
                ref_5.ttt as c0, 
                ref_5.student_id4 as c1, 
                ref_5.xxxxxxxx as c2, 
                ref_5.ttt as c3
              from 
                students as ref_4
                  inner join students3 as ref_5
                  on (ref_4.student_id = ref_5.student_id4 )
              where ref_4.student_id MOD
-- 1516266761
 ref_5.ttt) as subq_1
          on (ref_3.student_id4 ^
-- 1968217462
 ref_3.ttt)
        on ((subq_0.c13 ||
-- 1464415775
 subq_0.c11) 
            or ((select student_id from students)
                 <=
-- 1143408282
 ref_3.xxxxxxxx))
      on (((1=1)) 
          or ((subq_0.c14 ||
-- 1464415775
 subq_0.c21) 
            and ((1=1))))
    inner join (select  
              ref_6.student_id4 as c0, 
              ref_8.student_id2 as c1
            from 
              students3 as ref_6
                  inner join students as ref_7
                  on (((ref_6.xxxxxxxx >=
-- 1034514500
 ref_6.xxxxxxxx) 
                        or (ref_7.student_id is not NULL)) 
                      or (ref_6.xxxxxxxx &
-- 1469348094
 ref_7.student_id3))
                right join students as ref_8
                on (ref_6.ttt OR
-- 1874799051
 ref_6.xxxxxxxx)
            where ref_6.ttt XOR
-- 959372260
 ref_6.student_id4) as subq_2
        inner join students3 as ref_9
          inner join students3 as ref_10
            inner join students as ref_11
                inner join students3 as ref_12
                on (ref_12.ttt AND
-- 1415505363
 ref_11.student_id3)
              inner join students as ref_13
              on ((ref_13.student_id3 is NULL) 
                  and ((1<>1)))
            on (ref_10.xxxxxxxx = ref_12.xxxxxxxx )
          on (ref_10.xxxxxxxx XOR
-- 1001089438
 ref_11.student_id)
        on ((ref_12.xxxxxxxx !=
-- 1801979802
 ref_12.xxxxxxxx) 
            or ((ref_10.ttt *
-- 160051528
 ref_9.ttt) 
              and ((select ttt from students3)
                   >
-- 1197352298
 ref_12.xxxxxxxx)))
      left join (select  
              ref_14.student_id2 as c0, 
              ref_14.student_id as c1, 
              ref_15.student_id4 as c2, 
              13 as c3, 
              ref_14.student_id as c4, 
              ref_14.student_id2 as c5, 
              ref_14.student_id3 as c6, 
              ref_14.student_id as c7, 
              ref_15.ttt as c8, 
              ref_15.student_id4 as c9, 
              ref_15.ttt as c10
            from 
              students as ref_14
                inner join students3 as ref_15
                on ((ref_15.ttt *
-- 1409959708
 ref_15.xxxxxxxx) 
                    and (ref_15.xxxxxxxx is not NULL))
            where ref_15.xxxxxxxx /
-- 1782436840
 ref_15.xxxxxxxx) as subq_3
        inner join students3 as ref_16
            left join students3 as ref_17
            on ((select xxxxxxxx from students3)
                   =
-- 917679292
 ref_17.xxxxxxxx)
          right join students as ref_18
          on (ref_17.ttt >
-- 1197352298
 ref_16.xxxxxxxx)
        on (ref_17.student_id4 ^
-- 235745791
 ref_17.student_id4)
      on (LEFT
-- 776624031
(
            71,
            ref_12.xxxxxxxx) LIKE
-- 1144522535
 case when ref_12.xxxxxxxx <=
-- 1473442062
 (select ttt from students3)
                 then ref_16.xxxxxxxx else ref_16.xxxxxxxx end
            )
    on (subq_0.c6 = ref_13.student_id )
where (VALUES
-- 336428585
(
      ref_18.student_id3) AND
-- 1583571043
 subq_0.c13) 
  or (subq_1.c2 LIKE
-- 1503885238
 (select ttt from students3)
      )