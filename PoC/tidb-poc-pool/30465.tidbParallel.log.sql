select  
  coalesce(ref_5.student_id2,
    ref_0.student_id) as c0, 
  ref_5.student_id2 as c1, 
  ref_8.student_id4 as c2, 
  case when ((subq_1.c0 is not NULL) 
        and (case when (subq_0.c13 >
-- 1687332873
 ref_8.ttt) 
              or (subq_0.c3 OR
-- 496424175
 ref_2.student_id4) then ref_13.ttt else ref_13.ttt end
             OR
-- 1653754212
 subq_0.c0)) 
      or (subq_0.c6 MOD
-- 460431190
 coalesce(ref_2.ttt,
          (select ttt from students3)
            )) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c3, 
  DAY
-- 1300964936
(
    coalesce(ref_3.ttt,
      subq_0.c14)) as c4, 
  concat_ws
-- 352610331
(
    subq_0.c11,
    subq_0.c27) as c5, 
  ref_8.student_id4 as c6, 
  ref_2.ttt as c7
from 
  students as ref_0
    right join students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.ttt = ref_2.ttt )
              right join students3 as ref_3
              on (ref_1.ttt = ref_3.ttt )
            left join students as ref_4
            on (ref_3.ttt is NULL)
          inner join students as ref_5
              left join students as ref_6
                left join students as ref_7
                on ((select ttt from students3)
                       XOR
-- 991156615
 ref_6.student_id3)
              on ((1=1))
            inner join students3 as ref_8
            on (ref_6.student_id2 is NULL)
          on (53 is NULL)
        inner join (select  
              ref_10.ttt as c0, 
              ref_10.xxxxxxxx as c1, 
              ref_10.student_id4 as c2, 
              ref_9.ttt as c3, 
              ref_10.xxxxxxxx as c4, 
              ref_10.xxxxxxxx as c5, 
              ref_9.ttt as c6, 
              ref_10.ttt as c7, 
              ref_10.ttt as c8, 
              ref_9.xxxxxxxx as c9, 
              ref_10.student_id4 as c10, 
              ref_10.ttt as c11, 
              ref_10.xxxxxxxx as c12, 
              ref_9.ttt as c13, 
              ref_9.ttt as c14, 
              ref_9.student_id4 as c15, 
              52 as c16, 
              ref_10.student_id4 as c17, 
              (select student_id2 from students)
                 as c18, 
              ref_9.xxxxxxxx as c19, 
              ref_9.ttt as c20, 
              ref_9.xxxxxxxx as c21, 
              ref_10.student_id4 as c22, 
              ref_9.student_id4 as c23, 
              ref_10.xxxxxxxx as c24, 
              ref_10.xxxxxxxx as c25, 
              (select xxxxxxxx from students3)
                 as c26, 
              ref_10.xxxxxxxx as c27
            from 
              students3 as ref_9
                inner join students3 as ref_10
                on ((((((1=1)) 
                          and ((1=1))) 
                        and (ref_9.ttt is NULL)) 
                      or (ref_10.student_id4 MOD
-- 630466327
 ref_9.xxxxxxxx)) 
                    and (ref_9.ttt /
-- 1490865220
 (select xxxxxxxx from students3)
                        ))
            where ref_9.xxxxxxxx &&
-- 1475160574
 ref_9.student_id4) as subq_0
        on (EXISTS (
            select  
                ref_6.student_id2 as c0, 
                ref_12.student_id2 as c1, 
                ref_11.student_id2 as c2, 
                ref_6.student_id as c3
              from 
                students as ref_11
                  right join students as ref_12
                  on (subq_0.c14 >
-- 1687332873
 ref_2.ttt)
              where (1<>1)))
      inner join students3 as ref_13
        right join (select  
              ref_14.xxxxxxxx as c0
            from 
              students3 as ref_14
            where ref_14.student_id4 %
-- 1726579530
 ref_14.xxxxxxxx) as subq_1
        on ((subq_1.c0 is not NULL) 
            and ((ref_13.student_id4 is NULL) 
              and ((subq_1.c0 <=
-- 1286236129
 ref_13.student_id4) 
                and ((ref_13.student_id4 >
-- 789797141
 ref_13.ttt) 
                  and (ref_13.xxxxxxxx %
-- 176928911
 ref_13.student_id4)))))
      on (ref_3.ttt OR
-- 1653754212
 ref_1.ttt)
    on ((subq_0.c13 =
-- 1948223782
 ref_6.student_id2) 
        and (subq_0.c8 /
-- 1445913373
 ref_4.student_id))
where (case when subq_0.c11 /
-- 1490865220
 VALUES
-- 1220637267
(
          ref_13.student_id4) then ref_6.student_id3 else ref_6.student_id3 end
       |
-- 574027320
 subq_0.c6) 
  and (ADDDATE
-- 832316153
(
      case when ((EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  subq_1.c0 as c1, 
                  ref_0.student_id2 as c2, 
                  subq_1.c0 as c3, 
                  ref_4.student_id2 as c4, 
                  ref_1.xxxxxxxx as c5
                from 
                  students as ref_15
                where 95 <
-- 2111080261
 ref_13.ttt)) 
            and (ref_3.xxxxxxxx is not NULL)) 
          and (((ref_2.ttt |
-- 867266229
 subq_0.c27) 
              or (subq_1.c0 is NULL)) 
            or (null *
-- 1307347180
 ref_7.student_id)) then subq_0.c13 else subq_0.c13 end
        ,
      ref_4.student_id) <>
-- 1819635083
 subq_0.c20)