WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0
  from 
    students3 as ref_0
  where ref_0.xxxxxxxx %
-- 930369539
 ref_0.ttt), 

jennifer_1 AS (select  
    subq_0.c6 as c0, 
    subq_0.c3 as c1, 
    subq_0.c2 as c2, 
    subq_0.c2 as c3
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          54 as c4, 
          ref_1.student_id3 as c5, 
          ref_1.student_id as c6
        from 
          students as ref_1
        where ref_1.student_id /
-- 57079567
 FROM_UNIXTIME
-- 378104178
(
            (select student_id4 from students3)
              ,
            null)) as subq_0
  where subq_0.c1 ^
-- 1753390924
 subq_0.c4), 

jennifer_2 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id as c2
        from 
          students3 as ref_2
            right join students as ref_3
            on ((ref_3.student_id3 /
-- 1659131038
 null) 
                or ((ref_3.student_id2 =
-- 2084271978
 ref_2.xxxxxxxx) 
                  and ((ref_2.ttt is not NULL) 
                    and ((ref_2.xxxxxxxx !=
-- 1831172301
 ref_2.xxxxxxxx) 
                      or ((1<>1))))))
        where (1=1)) as subq_1
  where ((1<>1)) 
    or (EXISTS (
      select  
          ref_7.student_id4 as c0, 
          ref_4.student_id3 as c1, 
          (select student_id3 from students)
             as c2, 
          subq_1.c1 as c3, 
          ref_7.ttt as c4
        from 
          students as ref_4
              inner join students3 as ref_5
              on ((select ttt from students3)
                     >=
-- 202236076
 ref_5.ttt)
            right join students as ref_6
                left join students3 as ref_7
                on (ref_6.student_id2 = ref_7.student_id4 )
              right join students3 as ref_8
                inner join students as ref_9
                on (ref_8.student_id4 = ref_9.student_id )
              on (ref_9.student_id3 is not NULL)
            on ((1=1))
        where ref_5.student_id4 is not NULL))), 

jennifer_3 AS (select distinct 
    ref_13.xxxxxxxx as c0, 
    case when ref_15.ttt <=
-- 592164090
 ref_15.ttt then ref_13.ttt else ref_13.ttt end
       as c1, 
    ref_13.student_id4 as c2, 
    ref_14.xxxxxxxx as c3, 
    ref_12.xxxxxxxx as c4, 
    ref_15.ttt as c5, 
    subq_3.c2 as c6
  from 
    (select  
            ref_10.xxxxxxxx as c0, 
            ref_10.student_id4 as c1, 
            ref_10.student_id4 as c2, 
            ref_10.ttt as c3, 
            ref_10.ttt as c4, 
            ref_10.xxxxxxxx as c5, 
            ref_10.xxxxxxxx as c6, 
            ref_10.ttt as c7, 
            (select student_id2 from students)
               as c8, 
            ref_10.xxxxxxxx as c9, 
            ref_10.student_id4 as c10, 
            ref_10.ttt as c11, 
            (select student_id3 from students)
               as c12, 
            ref_10.ttt as c13
          from 
            students3 as ref_10
          where (ref_10.xxxxxxxx ^
-- 1355136414
 ref_10.student_id4) 
            and ((ref_10.student_id4 is not NULL) 
              and (EXISTS (
                select  
                    ref_11.ttt as c0, 
                    ref_11.xxxxxxxx as c1
                  from 
                    students3 as ref_11
                  where ref_10.ttt OR
-- 1055096860
 ref_10.student_id4)))) as subq_2
      inner join students3 as ref_12
        inner join students3 as ref_13
            inner join students3 as ref_14
              left join students3 as ref_15
              on (((1=1)) 
                  and (ref_14.student_id4 is NULL))
            on ((ref_13.student_id4 &
-- 2024890075
 ref_14.ttt) 
                or ((1=1)))
          inner join (select  
                ref_16.student_id4 as c0, 
                ref_16.ttt as c1, 
                ref_16.student_id4 as c2
              from 
                students3 as ref_16
              where ref_16.ttt &
-- 116105230
 ref_16.ttt) as subq_3
          on (ref_13.student_id4 LIKE
-- 1897561770
 ref_15.xxxxxxxx)
        on (ref_15.student_id4 AND
-- 2144167240
 ref_12.xxxxxxxx)
      on (((1=1)) 
          or (((1=1)) 
            or (ref_15.ttt is not NULL)))
  where ((1<>1)) 
    and ((1=1)))
select  
    case when subq_4.c5 is NULL then subq_5.c17 else subq_5.c17 end
       as c0, 
    subq_5.c21 as c1, 
    subq_5.c8 as c2, 
    subq_4.c10 as c3, 
    subq_4.c5 as c4, 
    subq_4.c6 as c5, 
    case when subq_6.c4 is NULL then subq_4.c11 else subq_4.c11 end
       as c6, 
    subq_4.c8 as c7, 
    subq_4.c7 as c8, 
    subq_4.c6 as c9
  from 
    (select  
              ref_18.c1 as c0, 
              ref_17.c0 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_18.c0 as c3, 
              ref_17.c0 as c4, 
              ref_17.c0 as c5, 
              ref_18.c1 as c6, 
              ref_17.c0 as c7, 
              (select ttt from students3)
                 as c8, 
              ref_18.c0 as c9, 
              18 as c10, 
              ref_18.c0 as c11
            from 
              jennifer_2 as ref_17
                inner join jennifer_1 as ref_18
                on (((((select ttt from students3)
                             AND
-- 295684475
 ref_18.c1) 
                        or (ref_18.c2 !=
-- 865543722
 (select ttt from students3)
                            )) 
                      and (ref_17.c0 LIKE
-- 1897561770
 null)) 
                    and (ref_18.c3 ^
-- 2025270015
 null))
            where (1<>1)) as subq_4
        left join (select  
              ref_19.c0 as c0, 
              ref_19.c0 as c1, 
              ref_19.c0 as c2, 
              ref_19.c0 as c3, 
              96 as c4, 
              ref_19.c0 as c5, 
              ref_19.c0 as c6, 
              ref_19.c0 as c7, 
              ref_19.c0 as c8, 
              ref_19.c0 as c9, 
              ref_19.c0 as c10, 
              ref_19.c0 as c11, 
              ref_19.c0 as c12, 
              72 as c13, 
              ref_19.c0 as c14, 
              ref_19.c0 as c15, 
              ref_19.c0 as c16, 
              ref_19.c0 as c17, 
              ref_19.c0 as c18, 
              ref_19.c0 as c19, 
              ref_19.c0 as c20, 
              ref_19.c0 as c21, 
              ref_19.c0 as c22, 
              ref_19.c0 as c23
            from 
              jennifer_0 as ref_19
            where (select ttt from students3)
                 !=
-- 1770016228
 (select ttt from students3)
                ) as subq_5
        on (null >=
-- 1274307021
 (select xxxxxxxx from students3)
              )
      right join (select  
            ref_20.c0 as c0, 
            ref_20.c0 as c1, 
            ref_21.student_id as c2, 
            ref_21.student_id3 as c3, 
            ref_21.student_id3 as c4, 
            ref_20.c0 as c5, 
            ref_20.c0 as c6, 
            ref_21.student_id3 as c7, 
            ref_21.student_id2 as c8
          from 
            jennifer_0 as ref_20
              left join students as ref_21
              on (((select xxxxxxxx from students3)
                       =
-- 1820025014
 null) 
                  or ((1=1)))
          where EXISTS (
            select  
                ref_22.c0 as c0, 
                ref_20.c0 as c1, 
                ref_20.c0 as c2, 
                ref_22.c0 as c3, 
                ref_21.student_id as c4
              from 
                jennifer_2 as ref_22
              where ((((1<>1)) 
                    and ((select ttt from students3)
                         <
-- 1543291530
 ref_21.student_id2)) 
                  or (ref_20.c0 is not NULL)) 
                or ((ref_21.student_id3 %
-- 216125060
 ref_21.student_id3) 
                  or (null &
-- 2054072415
 ref_22.c0)))) as subq_6
      on (subq_4.c1 = subq_6.c0 )
  where (STRCMP
-- 2129409253
(
        VALUES
-- 1543216584
(
          subq_4.c2),
        subq_5.c4) !=
-- 1930325509
 subq_4.c5) 
    and (subq_4.c2 &&
-- 706345994
 subq_4.c11)
