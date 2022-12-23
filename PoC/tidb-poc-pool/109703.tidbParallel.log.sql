select  
  ref_3.student_id4 as c0, 
  ref_1.xxxxxxxx as c1, 
  ref_15.student_id4 as c2, 
  ref_15.ttt as c3, 
  ref_1.student_id4 as c4, 
  9 as c5, 
  ref_1.xxxxxxxx as c6, 
  ref_5.student_id3 as c7
from 
  (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_0.student_id4 as c3, 
                ref_0.ttt as c4, 
                ref_0.ttt as c5, 
                ref_0.xxxxxxxx as c6, 
                ref_0.xxxxxxxx as c7, 
                ref_0.xxxxxxxx as c8, 
                ref_0.ttt as c9, 
                ref_0.student_id4 as c10, 
                ref_0.ttt as c11, 
                ref_0.student_id4 as c12, 
                ref_0.ttt as c13, 
                ref_0.student_id4 as c14, 
                ref_0.ttt as c15, 
                ref_0.student_id4 as c16
              from 
                students3 as ref_0
              where ((1=1)) 
                or ((((ref_0.ttt is NULL) 
                      or (ref_0.xxxxxxxx ||
-- 227068632
 ref_0.ttt)) 
                    or (ref_0.ttt XOR
-- 2074374581
 null)) 
                  and (ref_0.xxxxxxxx =
-- 1469703419
 ref_0.student_id4))) as subq_0
          left join students3 as ref_1
          on ((1<>1))
        inner join students as ref_2
            inner join students3 as ref_3
                inner join students3 as ref_4
                  left join students as ref_5
                  on (ref_4.xxxxxxxx ^
-- 1201145489
 ref_4.ttt)
                on (ref_5.student_id =
-- 2059509848
 ref_3.ttt)
              inner join students3 as ref_6
              on (((select xxxxxxxx from students3)
                       MOD
-- 1420169790
 ref_4.student_id4) 
                  or (ref_3.ttt MOD
-- 484036461
 null))
            on (ref_2.student_id3 is not NULL)
          inner join students as ref_7
            inner join students as ref_8
              left join students as ref_9
              on (EXISTS (
                  select  
                      ref_10.xxxxxxxx as c0, 
                      ref_10.xxxxxxxx as c1, 
                      ref_9.student_id as c2, 
                      ref_9.student_id as c3, 
                      ref_9.student_id as c4, 
                      ref_10.student_id4 as c5, 
                      ref_10.xxxxxxxx as c6, 
                      ref_9.student_id2 as c7, 
                      ref_8.student_id3 as c8, 
                      ref_10.xxxxxxxx as c9, 
                      ref_10.ttt as c10, 
                      ref_9.student_id2 as c11, 
                      ref_8.student_id as c12, 
                      ref_10.student_id4 as c13
                    from 
                      students3 as ref_10
                    where ref_10.xxxxxxxx &&
-- 1927647495
 null))
            on ((ref_7.student_id AND
-- 1119129706
 ref_8.student_id) 
                and ((((ref_7.student_id3 *
-- 468358023
 (select ttt from students3)
                          ) 
                      and ((((null >=
-- 174542394
 ref_7.student_id3) 
                            or (((1=1)) 
                              or (ref_9.student_id is NULL))) 
                          or ((1=1))) 
                        or (ref_9.student_id AND
-- 1119129706
 ref_8.student_id3))) 
                    or ((1=1))) 
                  and ((select ttt from students3)
                       ||
-- 382839441
 null)))
          on (ref_8.student_id2 LIKE
-- 1316819339
 ref_6.xxxxxxxx)
        on (ref_4.xxxxxxxx ^
-- 1201145489
 subq_0.c15)
      right join students3 as ref_11
            left join students3 as ref_12
            on (50 XOR
-- 1431399260
 ref_12.ttt)
          left join students as ref_13
              inner join students3 as ref_14
              on (ref_14.xxxxxxxx %
-- 258493785
 ref_14.student_id4)
            right join students3 as ref_15
            on (ref_15.ttt *
-- 535855657
 ref_14.ttt)
          on (ref_12.ttt XOR
-- 2074374581
 (select xxxxxxxx from students3)
                )
        left join students3 as ref_16
        on (ref_14.ttt ^
-- 287581221
 ref_15.ttt)
      on (EXISTS (
          select  
              51 as c0, 
              ref_17.student_id as c1, 
              ref_15.xxxxxxxx as c2, 
              ref_1.xxxxxxxx as c3
            from 
              students as ref_17
            where (ref_11.xxxxxxxx is NULL) 
              and ((1<>1))))
    inner join students as ref_18
      right join (select  
            ref_19.student_id3 as c0
          from 
            students as ref_19
          where (1=1)) as subq_1
      on (null &
-- 1904800816
 subq_1.c0)
    on (ref_13.student_id2 = ref_18.student_id )
where case when ref_9.student_id is NULL then nullif(subq_0.c4,
      subq_0.c9) else nullif(subq_0.c4,
      subq_0.c9) end
     %
-- 1675498940
 VALUES
-- 1275803427
(
    ref_1.xxxxxxxx)