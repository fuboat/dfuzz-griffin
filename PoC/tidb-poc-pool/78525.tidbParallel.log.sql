WITH 
jennifer_0 AS (select distinct 
    JSON_LENGTH
-- 806889408
(
      (select ttt from students3)
        ,
      subq_1.c3) as c0, 
    subq_2.c1 as c1
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            79 as c2, 
            66 as c3, 
            ref_0.student_id3 as c4
          from 
            students as ref_0
          where ((((null <
-- 1308330959
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_0.student_id is not NULL)) 
                and (EXISTS (
                  select  
                      ref_1.ttt as c0
                    from 
                      students3 as ref_1
                    where (1=1)))) 
              or ((EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      ref_2.student_id2 as c1
                    from 
                      students as ref_2
                    where (1<>1))) 
                or (null &
-- 281844238
 ref_0.student_id2))) 
            or (((1=1)) 
              and (ref_0.student_id2 MOD
-- 700975927
 (select ttt from students3)
                  ))) as subq_0
      right join (select  
              25 as c0, 
              ref_3.student_id3 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id3 as c3, 
              ref_3.student_id2 as c4, 
              ref_3.student_id as c5, 
              ref_3.student_id as c6
            from 
              students as ref_3
            where null !=
-- 302941604
 (select ttt from students3)
                ) as subq_1
        inner join students as ref_4
          right join (select  
                ref_5.student_id as c0, 
                (select student_id3 from students)
                   as c1
              from 
                students as ref_5
              where null *
-- 1134550627
 ref_5.student_id3) as subq_2
          on (((select student_id4 from students3)
                   AND
-- 232103654
 (select ttt from students3)
                  ) 
              or (null |
-- 1772020847
 null))
        on (subq_1.c5 = ref_4.student_id )
      on (subq_0.c3 is not NULL)
  where EXISTS (
    select  
        ref_6.student_id2 as c0, 
        nullif(subq_2.c1,
          subq_1.c6) as c1, 
        subq_1.c5 as c2, 
        ref_10.xxxxxxxx as c3, 
        (select student_id4 from students3)
           as c4, 
        subq_0.c1 as c5, 
        ref_8.student_id4 as c6, 
        ref_4.student_id3 as c7, 
        ref_9.student_id2 as c8, 
        ref_9.student_id2 as c9, 
        case when ref_7.ttt <=
-- 240263333
 ref_4.student_id3 then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
           as c10, 
        subq_2.c0 as c11, 
        (select student_id4 from students3)
           as c12, 
        subq_2.c0 as c13, 
        ref_7.student_id4 as c14
      from 
        students as ref_6
          inner join students3 as ref_7
            right join students3 as ref_8
                right join students as ref_9
                on ((1=1))
              left join students3 as ref_10
              on ((ref_10.xxxxxxxx |
-- 557878660
 ref_8.ttt) 
                  and (ref_10.ttt &
-- 1738982993
 subq_1.c6))
            on (ref_9.student_id3 *
-- 939183393
 ref_8.ttt)
          on (ref_6.student_id = ref_8.student_id4 )
      where (subq_2.c0 is not NULL) 
        and (ref_8.xxxxxxxx %
-- 1395668112
 ref_10.ttt))), 

jennifer_1 AS (select  
    subq_3.c1 as c0
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_11.student_id2 as c1
        from 
          students as ref_11
        where case when ref_11.student_id is not NULL then null else null end
             OR
-- 212993805
 ref_11.student_id) as subq_3
  where nullif(FROM_UNIXTIME
-- 450024451
(
        subq_3.c0,
        case when (select xxxxxxxx from students3)
               >
-- 953483303
 (select xxxxxxxx from students3)
               then null else null end
          ),
      coalesce((select ttt from students3)
          ,
        PERIOD_DIFF
-- 1818150997
(
          63,
          (select xxxxxxxx from students3)
            ))) &&
-- 1645722402
 subq_3.c0), 

jennifer_2 AS (select  
    case when ref_12.xxxxxxxx is not NULL then ref_12.student_id4 else ref_12.student_id4 end
       as c0
  from 
    students3 as ref_12
      left join (select  
            ref_14.student_id3 as c0, 
            ref_14.student_id2 as c1, 
            ref_14.student_id3 as c2, 
            ref_13.student_id4 as c3, 
            ref_13.xxxxxxxx as c4, 
            (select student_id2 from students)
               as c5
          from 
            students3 as ref_13
              right join students as ref_14
              on ((select student_id2 from students)
                     is NULL)
          where ref_14.student_id3 >
-- 1724694082
 ref_13.student_id4) as subq_4
      on (subq_4.c0 is NULL)
  where (1=1))
select  
    (select ttt from students3)
       as c0, 
    subq_6.c2 as c1
  from 
    (select  
            ref_17.c1 as c0
          from 
            jennifer_1 as ref_15
              left join jennifer_1 as ref_16
                inner join jennifer_0 as ref_17
                on (ref_16.c0 = ref_17.c1 )
              on ((1<>1))
          where ref_17.c0 is NULL) as subq_5
      inner join jennifer_1 as ref_18
          inner join jennifer_2 as ref_19
          on (ref_18.c0 = ref_19.c0 )
        right join (select  
                ref_20.c0 as c0, 
                59 as c1, 
                ref_20.c0 as c2
              from 
                jennifer_1 as ref_20
                  left join jennifer_0 as ref_21
                  on ((ref_21.c0 <>
-- 2026816104
 (select ttt from students3)
                          ) 
                      or (ref_20.c0 |
-- 203706802
 null))
              where (1=1)) as subq_6
          inner join students3 as ref_22
            right join jennifer_2 as ref_23
            on (ref_22.student_id4 = ref_23.c0 )
          on (subq_6.c2 = ref_23.c0 )
        on (ref_22.xxxxxxxx <
-- 815611343
 ref_22.student_id4)
      on (ref_22.xxxxxxxx |
-- 557878660
 VALUES
-- 383986452
(
            subq_6.c1))
  where (ref_18.c0 is not NULL) 
    and (null |
-- 169916240
 ref_22.ttt)
