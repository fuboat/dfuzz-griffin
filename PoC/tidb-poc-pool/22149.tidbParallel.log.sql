select distinct 
  ref_20.ttt as c0
from 
  (select  
            ref_2.student_id2 as c0
          from 
            students3 as ref_0
              right join students3 as ref_1
                right join students as ref_2
                on (ref_2.student_id3 <>
-- 1884526473
 ref_1.xxxxxxxx)
              on ((ref_2.student_id3 /
-- 1425253502
 ref_1.ttt) 
                  and ((1=1)))
          where ((1=1)) 
            and (EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_1.student_id4 as c1, 
                  ref_2.student_id3 as c2, 
                  ref_2.student_id3 as c3, 
                  ref_1.ttt as c4, 
                  ref_1.student_id4 as c5, 
                  ref_0.xxxxxxxx as c6
                from 
                  students as ref_3
                where (ref_0.ttt =
-- 1689689510
 ref_1.ttt) 
                  or (ref_1.ttt is not NULL)))) as subq_0
      right join students as ref_4
            right join students as ref_5
              inner join students as ref_6
                right join students3 as ref_7
                on ((1<>1))
              on ((ref_7.student_id4 is not NULL) 
                  and (ref_7.ttt *
-- 2048214855
 (select xxxxxxxx from students3)
                      ))
            on ((ref_7.ttt &&
-- 325068642
 ref_7.xxxxxxxx) 
                and (ref_7.student_id4 ^
-- 147418535
 ref_5.student_id2))
          right join students3 as ref_8
            inner join students as ref_9
              right join students as ref_10
              on (ref_10.student_id3 *
-- 1678629433
 (select xxxxxxxx from students3)
                    )
            on ((ref_8.ttt >=
-- 541598266
 ref_10.student_id2) 
                or (ref_10.student_id is not NULL))
          on (ref_4.student_id3 = ref_9.student_id )
        inner join students3 as ref_11
          inner join students as ref_12
          on (ref_11.xxxxxxxx AND
-- 1202327684
 ref_11.ttt)
        on (ref_7.ttt <>
-- 1138588921
 ref_9.student_id3)
      on (ref_5.student_id2 is NULL)
    inner join students3 as ref_13
          inner join (select  
                ref_14.ttt as c0, 
                ref_14.ttt as c1, 
                ref_14.xxxxxxxx as c2, 
                ref_14.ttt as c3, 
                ref_14.ttt as c4, 
                ref_14.student_id4 as c5, 
                ref_14.ttt as c6, 
                ref_14.student_id4 as c7, 
                ref_14.student_id4 as c8, 
                ref_14.xxxxxxxx as c9
              from 
                students3 as ref_14
              where ((ref_14.xxxxxxxx *
-- 2034078348
 ref_14.student_id4) 
                  or (ref_14.ttt *
-- 1343072975
 ref_14.ttt)) 
                and (ref_14.student_id4 ||
-- 1220554
 ref_14.student_id4)) as subq_1
          on (subq_1.c0 |
-- 72811659
 subq_1.c8)
        right join students3 as ref_15
        on (subq_1.c6 = ref_15.ttt )
      right join (select  
                ref_16.student_id as c0, 
                ref_16.student_id2 as c1, 
                ref_16.student_id as c2, 
                ref_16.student_id2 as c3, 
                ref_16.student_id3 as c4
              from 
                students as ref_16
              where (select xxxxxxxx from students3)
                   &
-- 283822651
 null) as subq_2
          right join students as ref_17
          on ((1=1))
        inner join (select  
                ref_18.student_id2 as c0, 
                ref_18.student_id as c1, 
                ref_18.student_id as c2
              from 
                students as ref_18
              where (select xxxxxxxx from students3)
                   %
-- 1053205362
 (select ttt from students3)
                  ) as subq_3
          left join students as ref_19
              right join students3 as ref_20
              on ((1<>1))
            inner join students as ref_21
            on (ref_21.student_id3 XOR
-- 1088132142
 ref_20.ttt)
          on ((1=1))
        on (ref_17.student_id = ref_20.student_id4 )
      on (subq_2.c4 >
-- 651892188
 ref_20.ttt)
    on (subq_1.c3 ^
-- 1133192250
 case when ref_11.xxxxxxxx ||
-- 1951271357
 subq_1.c0 then subq_1.c9 else subq_1.c9 end
          )
where VALUES
-- 1466604828
(
    ref_10.student_id) *
-- 575884371
 ref_11.xxxxxxxx