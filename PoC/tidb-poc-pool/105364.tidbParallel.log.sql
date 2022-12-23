WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
  where LAST_DAY
-- 410638566
(
      case when FIND_IN_SET
-- 887815939
(
            null,
            (select xxxxxxxx from students3)
              ) >=
-- 2114168275
 (select ttt from students3)
             then ref_0.student_id3 else ref_0.student_id3 end
        ) <
-- 73333996
 null), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id3 as c1, 
    (select student_id4 from students3)
       as c2, 
    nullif(ref_1.student_id2,
      ref_1.student_id2) as c3, 
    ref_1.student_id as c4, 
    ref_1.student_id3 as c5
  from 
    students as ref_1
      inner join (select  
            ref_2.ttt as c0, 
            ref_2.ttt as c1, 
            ref_2.ttt as c2, 
            90 as c3, 
            ref_2.ttt as c4, 
            ref_2.student_id4 as c5, 
            ref_2.xxxxxxxx as c6, 
            ref_2.ttt as c7
          from 
            students3 as ref_2
          where ref_2.student_id4 XOR
-- 804798971
 ref_2.ttt) as subq_0
      on (76 is NULL)
  where subq_0.c3 is NULL), 

jennifer_2 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          ref_4.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_6.student_id as c4
        from 
          students as ref_3
              inner join students as ref_4
              on (null OR
-- 1431399260
 ref_4.student_id)
            inner join students as ref_5
              left join students as ref_6
              on (ref_5.student_id3 = ref_6.student_id )
            on (ref_4.student_id3 =
-- 1177787814
 ref_6.student_id)
        where ((select xxxxxxxx from students3)
               <>
-- 1470976763
 null) 
          and (ref_5.student_id2 LIKE
-- 1208734689
 ref_6.student_id3)) as subq_1
  where case when ((1<>1)) 
        or ((1<>1)) then null else null end
       >
-- 605419535
 BIT_COUNT
-- 160996816
(
      case when (select xxxxxxxx from students3)
             is NULL then subq_1.c2 else subq_1.c2 end
        )), 

jennifer_3 AS (select  
    subq_2.c3 as c0, 
    subq_2.c0 as c1, 
    subq_2.c2 as c2, 
    subq_2.c0 as c3, 
    coalesce(subq_2.c3,
      subq_2.c0) as c4, 
    subq_2.c0 as c5, 
    subq_2.c3 as c6, 
    subq_2.c3 as c7, 
    subq_2.c3 as c8
  from 
    (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id2 as c2, 
          ref_7.student_id as c3, 
          ref_7.student_id2 as c4
        from 
          students as ref_7
        where EXISTS (
          select  
              ref_7.student_id as c0, 
              ref_7.student_id as c1, 
              (select student_id from students)
                 as c2, 
              ref_8.xxxxxxxx as c3, 
              ref_7.student_id3 as c4, 
              ref_7.student_id2 as c5, 
              ref_7.student_id2 as c6, 
              ref_8.ttt as c7, 
              ref_8.xxxxxxxx as c8, 
              ref_8.ttt as c9, 
              ref_7.student_id3 as c10, 
              (select ttt from students3)
                 as c11, 
              ref_7.student_id as c12, 
              ref_8.ttt as c13
            from 
              students3 as ref_8
            where ref_7.student_id is NULL)) as subq_2
  where (subq_2.c4 MOD
-- 595379851
 (select xxxxxxxx from students3)
        ) 
    or (subq_2.c4 is not NULL))
select  
    nullif(ref_9.c0,
      ref_11.c2) as c0, 
    ref_12.ttt as c1, 
    (select student_id from students)
       as c2, 
    ref_9.c4 as c3, 
    subq_3.c0 as c4, 
    case when ref_15.xxxxxxxx is not NULL then ref_17.c5 else ref_17.c5 end
       as c5, 
    ref_17.c5 as c6, 
    subq_4.c0 as c7, 
    ref_16.ttt as c8, 
    subq_3.c0 as c9, 
    ref_12.ttt as c10, 
    subq_3.c0 as c11, 
    ref_9.c4 as c12, 
    subq_4.c1 as c13, 
    subq_3.c0 as c14
  from 
    jennifer_1 as ref_9
            right join students3 as ref_10
                inner join jennifer_1 as ref_11
                on (ref_10.xxxxxxxx AND
-- 842217685
 ref_10.xxxxxxxx)
              left join students3 as ref_12
              on (ref_10.student_id4 = ref_12.student_id4 )
            on (EXISTS (
                select  
                    ref_11.c0 as c0, 
                    ref_10.ttt as c1, 
                    ref_10.xxxxxxxx as c2, 
                    ref_11.c2 as c3, 
                    (select student_id4 from students3)
                       as c4, 
                    ref_9.c4 as c5, 
                    ref_13.student_id4 as c6, 
                    ref_12.ttt as c7, 
                    ref_12.xxxxxxxx as c8, 
                    ref_13.xxxxxxxx as c9, 
                    ref_13.student_id4 as c10, 
                    ref_13.xxxxxxxx as c11, 
                    ref_12.student_id4 as c12
                  from 
                    students3 as ref_13
                  where EXISTS (
                    select  
                        ref_10.ttt as c0, 
                        (select xxxxxxxx from students3)
                           as c1, 
                        ref_13.xxxxxxxx as c2, 
                        ref_14.c0 as c3, 
                        ref_14.c0 as c4
                      from 
                        jennifer_2 as ref_14
                      where (1=1))))
          right join students3 as ref_15
          on (ref_11.c3 >
-- 789797141
 ref_15.xxxxxxxx)
        inner join students3 as ref_16
            right join jennifer_1 as ref_17
            on ((1<>1))
          inner join (select  
                ref_18.student_id3 as c0
              from 
                students as ref_18
              where (ref_18.student_id2 is not NULL) 
                and (null &
-- 456959710
 null)) as subq_3
          on (((ref_16.xxxxxxxx AND
-- 661625290
 ref_16.ttt) 
                and (null *
-- 637945550
 ref_17.c1)) 
              and ((1<>1)))
        on (ref_16.ttt &&
-- 1941754140
 ref_12.xxxxxxxx)
      inner join (select  
            ref_19.xxxxxxxx as c0, 
            ref_19.student_id4 as c1, 
            ref_19.xxxxxxxx as c2
          from 
            students3 as ref_19
          where EXISTS (
            select  
                ref_20.student_id4 as c0, 
                95 as c1, 
                ref_20.ttt as c2, 
                ref_20.ttt as c3
              from 
                students3 as ref_20
              where (ref_19.ttt MOD
-- 1420169790
 null) 
                and (ref_19.xxxxxxxx <>
-- 1470976763
 ref_20.xxxxxxxx))) as subq_4
      on (VALUES
-- 1275803427
(
            ref_9.c2) <>
-- 1286236129
 ref_16.ttt)
  where (ref_9.c5 <
-- 73333996
 null) 
    or (ref_12.ttt *
-- 1988967060
 case when subq_4.c2 |
-- 481651341
 ref_11.c2 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        )
