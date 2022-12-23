WITH 
jennifer_0 AS (select  
    ref_19.student_id as c0, 
    ref_6.ttt as c1, 
    ref_11.xxxxxxxx as c2, 
    ref_12.student_id4 as c3, 
    ref_15.xxxxxxxx as c4, 
    ref_6.student_id4 as c5
  from 
    students as ref_0
            inner join students as ref_1
              inner join students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id = ref_3.student_id )
                inner join students as ref_4
                on ((select ttt from students3)
                       <=
-- 1569229320
 (select xxxxxxxx from students3)
                      )
              on (null |
-- 29777560
 ref_1.student_id2)
            on (null MOD
-- 1081174232
 ref_3.student_id2)
          right join students as ref_5
          on ((select ttt from students3)
                 XOR
-- 959372260
 (select ttt from students3)
                )
        left join students3 as ref_6
              right join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
            inner join students3 as ref_8
            on ((ref_6.student_id4 %
-- 1911759956
 ref_6.xxxxxxxx) 
                or (ref_8.ttt XOR
-- 159473059
 ref_8.student_id4))
          right join students as ref_9
          on (ref_7.student_id3 = ref_9.student_id )
        on (ref_8.ttt is NULL)
      right join students3 as ref_10
        left join students3 as ref_11
                inner join students3 as ref_12
                on ((1=1))
              left join students as ref_13
              on (ref_12.student_id4 = ref_13.student_id )
            left join students3 as ref_14
            on (ref_11.ttt =
-- 476667372
 ref_13.student_id3)
          inner join students3 as ref_15
              left join students as ref_16
              on (ref_16.student_id3 %
-- 1911759956
 ref_15.xxxxxxxx)
            inner join students3 as ref_17
                inner join students3 as ref_18
                on (ref_17.xxxxxxxx *
-- 2142757034
 ref_18.student_id4)
              inner join students as ref_19
              on (ref_19.student_id is not NULL)
            on (ref_18.ttt /
-- 1476153275
 ref_17.xxxxxxxx)
          on (ref_12.ttt = ref_15.ttt )
        on ((select student_id from students)
               >
-- 292218004
 ref_13.student_id)
      on (((ref_8.xxxxxxxx ||
-- 107734713
 ref_8.ttt) 
            and (ref_5.student_id3 OR
-- 1112720090
 39)) 
          or (((ref_18.xxxxxxxx AND
-- 820697697
 ref_4.student_id) 
              or ((84 MOD
-- 1186631626
 ref_10.xxxxxxxx) 
                and ((EXISTS (
                    select  
                        ref_1.student_id3 as c0, 
                        ref_4.student_id2 as c1, 
                        73 as c2, 
                        ref_9.student_id3 as c3, 
                        ref_14.xxxxxxxx as c4, 
                        ref_16.student_id2 as c5, 
                        ref_11.xxxxxxxx as c6
                      from 
                        students3 as ref_20
                      where (1=1))) 
                  or ((select ttt from students3)
                       &&
-- 317097467
 ref_10.ttt)))) 
            or ((ref_17.xxxxxxxx MOD
-- 1630634994
 ref_17.xxxxxxxx) 
              or (ref_6.student_id4 !=
-- 1967513926
 ref_9.student_id))))
  where ref_8.ttt >
-- 337739299
 case when ref_9.student_id3 *
-- 200747796
 ref_10.ttt then ref_15.ttt else ref_15.ttt end
      )
select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2
  from 
    (select distinct 
          ref_22.student_id2 as c0
        from 
          students3 as ref_21
                left join students as ref_22
                on (ref_21.ttt ||
-- 629593614
 ref_21.student_id4)
              right join students as ref_23
              on (ref_21.student_id4 = ref_23.student_id )
            right join students as ref_24
              inner join jennifer_0 as ref_25
              on ((1<>1))
            on (ref_24.student_id2 /
-- 653468858
 ref_25.c1)
        where ref_23.student_id3 is not NULL) as subq_0
  where case when (select ttt from students3)
           !=
-- 1804289383
 VALUES
-- 1791559189
(
          subq_0.c0) then nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) else nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       |
-- 2073785404
 subq_0.c0
