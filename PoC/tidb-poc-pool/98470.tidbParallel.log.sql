WITH 
jennifer_0 AS (select  
    case when coalesce(ref_4.ttt,
          ref_7.ttt) >=
-- 370751884
 ref_8.student_id3 then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
       as c0
  from 
    students3 as ref_0
      right join students as ref_1
          left join students3 as ref_2
            inner join students3 as ref_3
                  left join students3 as ref_4
                  on (ref_3.student_id4 = ref_4.student_id4 )
                right join students3 as ref_5
                on ((ref_3.ttt &&
-- 281844238
 ref_3.ttt) 
                    and (ref_4.student_id4 LIKE
-- 1738912494
 ref_3.xxxxxxxx))
              right join students3 as ref_6
              on ((((ref_4.ttt is not NULL) 
                      or ((1=1))) 
                    and (ref_4.student_id4 is not NULL)) 
                  and ((1=1)))
            on (((1<>1)) 
                and (((1=1)) 
                  and (((1=1)) 
                    or (ref_4.student_id4 ^
-- 804798971
 ref_6.ttt))))
          on ((ref_3.student_id4 is not NULL) 
              or (((ref_2.ttt is not NULL) 
                  or (11 is NULL)) 
                or (((ref_5.xxxxxxxx AND
-- 682048425
 ref_4.student_id4) 
                    or (null MOD
-- 842898927
 ref_1.student_id)) 
                  and (ref_4.ttt =
-- 197629923
 ref_1.student_id))))
        left join students3 as ref_7
          inner join students as ref_8
          on ((ref_8.student_id ^
-- 804798971
 ref_7.ttt) 
              and (ref_7.xxxxxxxx AND
-- 1070196444
 ref_7.ttt))
        on (ref_2.student_id4 &
-- 648732992
 null)
      on (ref_4.student_id4 MOD
-- 985119375
 ref_5.xxxxxxxx)
  where EXISTS (
    select  
        ref_0.ttt as c0, 
        ref_9.student_id4 as c1, 
        (select student_id2 from students)
           as c2
      from 
        students3 as ref_9
      where EXISTS (
        select  
            ref_0.xxxxxxxx as c0, 
            ref_0.ttt as c1, 
            ref_5.xxxxxxxx as c2, 
            ref_7.student_id4 as c3, 
            ref_7.ttt as c4, 
            (select student_id from students)
               as c5, 
            ref_3.student_id4 as c6
          from 
            students3 as ref_10
          where EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                ref_8.student_id2 as c1, 
                ref_3.ttt as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_3.student_id4 as c4, 
                ref_10.ttt as c5, 
                ref_2.student_id4 as c6, 
                ref_10.student_id4 as c7
              from 
                students as ref_11
              where ref_3.ttt <=
-- 670272225
 ref_6.xxxxxxxx)))), 

jennifer_1 AS (select  
    ref_16.student_id3 as c0, 
    ref_17.student_id3 as c1, 
    subq_0.c2 as c2, 
    ref_17.student_id as c3, 
    ref_16.student_id3 as c4, 
    ref_16.student_id3 as c5, 
    TAN
-- 718328516
(
      ref_16.student_id) as c6
  from 
    (select  
            ref_12.student_id as c0, 
            ref_13.student_id3 as c1, 
            ref_12.student_id2 as c2, 
            ref_12.student_id3 as c3, 
            ref_13.student_id2 as c4, 
            ref_13.student_id2 as c5, 
            ref_14.student_id4 as c6
          from 
            students as ref_12
                inner join students as ref_13
                on ((select xxxxxxxx from students3)
                       ||
-- 574027320
 null)
              inner join students3 as ref_14
              on (EXISTS (
                  select  
                      (select student_id2 from students)
                         as c0
                    from 
                      students as ref_15
                    where null <
-- 1673155181
 (select student_id from students)
                        ))
          where (1<>1)) as subq_0
      inner join students as ref_16
        inner join students as ref_17
        on (((ref_17.student_id OR
-- 1669165879
 (select ttt from students3)
                  ) 
              or ((select ttt from students3)
                   ||
-- 1007378125
 ref_17.student_id2)) 
            or ((select ttt from students3)
                 &&
-- 875717581
 (select xxxxxxxx from students3)
                ))
      on ((select ttt from students3)
             |
-- 2142068427
 subq_0.c3)
  where (1<>1)), 

jennifer_2 AS (select  
    (select student_id3 from students)
       as c0, 
    subq_1.c2 as c1, 
    subq_1.c2 as c2, 
    62 as c3, 
    subq_1.c3 as c4, 
    subq_1.c5 as c5
  from 
    (select  
          ref_18.xxxxxxxx as c0, 
          ref_18.student_id4 as c1, 
          ref_18.ttt as c2, 
          ref_18.student_id4 as c3, 
          ref_18.ttt as c4, 
          ref_18.student_id4 as c5
        from 
          students3 as ref_18
        where (null %
-- 1338620985
 ref_18.ttt) 
          and (ref_18.xxxxxxxx OR
-- 436877981
 ref_18.ttt)) as subq_1
  where subq_1.c4 is NULL), 

jennifer_3 AS (select  
    ref_22.student_id2 as c0, 
    UUID_TO_BIN
-- 577235957
(
      null) as c1, 
    ref_21.student_id3 as c2, 
    ref_19.student_id3 as c3, 
    ref_22.student_id2 as c4
  from 
    students as ref_19
      inner join students as ref_20
          left join students as ref_21
          on ((select xxxxxxxx from students3)
                 LIKE
-- 1646400734
 ref_20.student_id)
        right join students as ref_22
        on (ref_20.student_id2 XOR
-- 1575655191
 null)
      on ((null <=
-- 899412819
 (select xxxxxxxx from students3)
              ) 
          and ((1=1)))
  where (case when ref_20.student_id =
-- 1984459928
 (select xxxxxxxx from students3)
             then VALUES
-- 472401461
(
          ref_20.student_id3) else VALUES
-- 472401461
(
          ref_20.student_id3) end
         MOD
-- 1819631361
 (select xxxxxxxx from students3)
        ) 
    and ((ref_22.student_id is NULL) 
      or (nullif(1,
          ref_22.student_id) |
-- 344323580
 45)))
select  
    ref_24.c3 as c0, 
    ref_23.c1 as c1
  from 
    jennifer_2 as ref_23
      right join jennifer_3 as ref_24
      on (((ref_23.c5 !=
-- 1180889079
 (select ttt from students3)
                ) 
            or ((ref_23.c3 is NULL) 
              and ((1<>1)))) 
          or ((select student_id from students)
               >=
-- 484784786
 ref_23.c1))
  where (case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         MOD
-- 239306466
 null) 
    or ((((ref_23.c2 |
-- 2142068427
 ref_23.c0) 
          and (ref_23.c1 MOD
-- 1626136052
 ref_23.c5)) 
        or (ref_23.c4 &&
-- 1645722402
 ref_23.c1)) 
      or ((ref_23.c4 <=
-- 642527007
 (select xxxxxxxx from students3)
            ) 
        and ((1=1))))
