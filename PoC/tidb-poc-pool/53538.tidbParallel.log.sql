select  
  ref_9.student_id2 as c0, 
  case when (ref_17.xxxxxxxx &
-- 180452320
 ref_27.student_id) 
      or (ref_15.ttt =
-- 1820025014
 ref_12.xxxxxxxx) then subq_2.c0 else subq_2.c0 end
     as c1, 
  ref_9.student_id as c2, 
  case when subq_1.c2 &&
-- 972929446
 subq_1.c7 then ref_19.student_id4 else ref_19.student_id4 end
     as c3
from 
  students as ref_0
          inner join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id2 = ref_2.student_id )
            right join students3 as ref_3
            on (ref_3.xxxxxxxx >=
-- 662177809
 ref_3.xxxxxxxx)
          on (ref_3.ttt &
-- 511066057
 (select student_id from students)
                )
        inner join (select  
              ref_4.ttt as c0, 
              78 as c1
            from 
              students3 as ref_4
            where ref_4.student_id4 is not NULL) as subq_0
        on (ref_3.ttt <
-- 1589409571
 ref_3.xxxxxxxx)
      inner join (select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_6.student_id3 as c1, 
            ref_6.student_id as c2, 
            ref_5.student_id2 as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id2 as c5, 
            ref_6.student_id3 as c6, 
            ref_5.student_id3 as c7, 
            ref_5.student_id as c8, 
            ref_6.student_id3 as c9, 
            ref_6.student_id3 as c10
          from 
            students as ref_5
              inner join students as ref_6
              on (null <>
-- 1471551939
 (select ttt from students3)
                    )
          where ref_6.student_id3 LIKE
-- 2145683577
 74) as subq_1
      on ((EXISTS (
            select  
                40 as c0, 
                ref_3.xxxxxxxx as c1
              from 
                students as ref_7
              where ref_3.student_id4 is NULL)) 
          or (ref_3.ttt LIKE
-- 1413792150
 (select ttt from students3)
              ))
    right join students as ref_8
                left join students as ref_9
                on (null LIKE
-- 1771503883
 (select ttt from students3)
                      )
              inner join students3 as ref_10
              on (ref_10.xxxxxxxx &&
-- 329711190
 ref_8.student_id)
            left join students3 as ref_11
              left join students3 as ref_12
              on ((1<>1))
            on (ref_8.student_id2 is not NULL)
          left join (select  
                ref_13.student_id2 as c0
              from 
                students as ref_13
              where (1=1)) as subq_2
          on ((select ttt from students3)
                 XOR
-- 1355705377
 ref_12.student_id4)
        left join students as ref_14
              right join students3 as ref_15
              on ((ref_15.ttt MOD
-- 120027587
 ref_15.ttt) 
                  or (ref_14.student_id is NULL))
            right join students as ref_16
              inner join students3 as ref_17
              on (((ref_16.student_id is NULL) 
                    or (ref_17.xxxxxxxx MOD
-- 1375496790
 (select xxxxxxxx from students3)
                        )) 
                  and (ref_16.student_id >=
-- 1274307021
 ref_16.student_id3))
            on (((((select student_id2 from students)
                         is NULL) 
                    or (ref_17.ttt %
-- 360140678
 null)) 
                  and ((ref_16.student_id AND
-- 1062057539
 ref_15.ttt) 
                    and (ref_15.xxxxxxxx %
-- 2138356941
 ref_15.ttt))) 
                or ((ref_14.student_id3 MOD
-- 1141010563
 ref_16.student_id2) 
                  or (ref_16.student_id3 AND
-- 746263266
 ref_17.xxxxxxxx)))
          inner join students3 as ref_18
                right join students3 as ref_19
                  inner join students as ref_20
                  on (ref_19.xxxxxxxx is not NULL)
                on ((((ref_18.xxxxxxxx OR
-- 493379753
 ref_19.ttt) 
                        and ((EXISTS (
                            select  
                                ref_20.student_id2 as c0, 
                                91 as c1, 
                                ref_20.student_id as c2, 
                                ref_18.student_id4 as c3
                              from 
                                students as ref_21
                              where 50 is not NULL)) 
                          or ((1=1)))) 
                      or ((1<>1))) 
                    or ((ref_18.ttt is NULL) 
                      and ((ref_20.student_id2 /
-- 578884665
 ref_18.xxxxxxxx) 
                        and ((ref_18.ttt <
-- 1056116847
 ref_20.student_id) 
                          and (84 ||
-- 801844274
 ref_18.ttt)))))
              right join students as ref_22
                right join students as ref_23
                on ((select ttt from students3)
                       !=
-- 1887372903
 (select ttt from students3)
                      )
              on ((EXISTS (
                    select  
                        ref_18.xxxxxxxx as c0, 
                        (select student_id4 from students3)
                           as c1, 
                        ref_18.xxxxxxxx as c2, 
                        ref_18.xxxxxxxx as c3, 
                        (select ttt from students3)
                           as c4, 
                        ref_23.student_id as c5, 
                        ref_22.student_id2 as c6, 
                        ref_22.student_id as c7, 
                        ref_20.student_id as c8, 
                        ref_23.student_id as c9, 
                        ref_24.student_id4 as c10, 
                        ref_20.student_id2 as c11, 
                        ref_23.student_id2 as c12, 
                        ref_24.student_id4 as c13, 
                        ref_20.student_id as c14, 
                        ref_23.student_id as c15, 
                        ref_20.student_id as c16, 
                        ref_22.student_id2 as c17, 
                        ref_22.student_id as c18, 
                        ref_24.student_id4 as c19, 
                        ref_18.student_id4 as c20, 
                        (select student_id from students)
                           as c21
                      from 
                        students3 as ref_24
                      where (1=1))) 
                  or ((ref_18.xxxxxxxx =
-- 1547586952
 ref_18.xxxxxxxx) 
                    or ((1<>1))))
            inner join students as ref_25
              right join students as ref_26
              on ((select xxxxxxxx from students3)
                     ||
-- 1561610652
 (select ttt from students3)
                    )
            on (ref_23.student_id3 = ref_26.student_id )
          on ((1=1))
        on (subq_2.c0 = ref_14.student_id )
      right join students as ref_27
      on ((ref_19.ttt OR
-- 197854369
 ref_9.student_id) 
          or (ref_20.student_id2 AND
-- 1062057539
 ref_18.ttt))
    on (coalesce((select ttt from students3)
            ,
          subq_0.c0) >
-- 902814195
 subq_1.c0)
where ref_11.xxxxxxxx <=
-- 1774629234
 atan
-- 600621946
(
    VALUES
-- 698778155
(
      ref_23.student_id2),
    ref_10.xxxxxxxx)