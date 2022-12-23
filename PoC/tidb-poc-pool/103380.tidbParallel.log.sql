WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c4 as c1
  from 
    (select  
          ref_2.student_id4 as c0, 
          ref_1.student_id4 as c1, 
          ref_3.student_id as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          ref_2.ttt as c5, 
          ref_3.student_id as c6, 
          ref_0.ttt as c7, 
          ref_1.ttt as c8, 
          ref_0.xxxxxxxx as c9
        from 
          students3 as ref_0
            right join students3 as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              on (ref_2.xxxxxxxx ||
-- 124666328
 ref_2.xxxxxxxx)
            on ((select ttt from students3)
                   <>
-- 1472713773
 ref_0.student_id4)
        where ref_0.ttt is NULL) as subq_0
  where (subq_0.c7 <
-- 1359512183
 subq_0.c1) 
    and (subq_0.c7 <
-- 1359512183
 VALUES
-- 420544861
(
        subq_0.c3))), 

jennifer_1 AS (select  
    ref_4.ttt as c0, 
    ref_4.ttt as c1, 
    ref_4.ttt as c2, 
    ref_4.student_id4 as c3
  from 
    students3 as ref_4
  where EXISTS (
    select  
        ref_4.ttt as c0, 
        ref_11.xxxxxxxx as c1, 
        ref_8.student_id as c2
      from 
        students3 as ref_5
          inner join students3 as ref_6
              inner join students as ref_7
                left join students as ref_8
                  inner join students as ref_9
                  on (ref_8.student_id = ref_9.student_id )
                on (ref_4.xxxxxxxx *
-- 155324914
 ref_7.student_id)
              on (ref_4.ttt &
-- 939819582
 ref_6.ttt)
            inner join students as ref_10
              inner join students3 as ref_11
                inner join students3 as ref_12
                on (ref_12.xxxxxxxx is NULL)
              on (ref_12.ttt <=
-- 1346811305
 ref_4.student_id4)
            on ((ref_4.xxxxxxxx >=
-- 364319529
 ref_12.ttt) 
                and (ref_9.student_id2 &&
-- 221558440
 ref_12.ttt))
          on ((1=1))
      where ref_8.student_id is not NULL)), 

jennifer_2 AS (select  
    json_object
-- 123204721
(
      2,
      coalesce(nullif((select xxxxxxxx from students3)
            ,
          case when ((select student_id4 from students3)
                   =
-- 719346228
 subq_1.c0) 
              or (subq_2.c0 ^
-- 1280631491
 subq_1.c0) then null else null end
            ),
        (select xxxxxxxx from students3)
          )) as c0, 
    subq_2.c1 as c1
  from 
    (select  
            (select ttt from students3)
               as c0, 
            ref_13.student_id2 as c1, 
            ref_13.student_id3 as c2, 
            ref_13.student_id as c3, 
            ref_13.student_id as c4, 
            56 as c5, 
            ref_13.student_id2 as c6, 
            ref_13.student_id3 as c7
          from 
            students as ref_13
          where EXISTS (
            select  
                56 as c0, 
                ref_15.xxxxxxxx as c1
              from 
                students3 as ref_14
                  left join students3 as ref_15
                  on (ref_14.ttt = ref_15.ttt )
              where ref_13.student_id3 <
-- 968338082
 ref_13.student_id3)) as subq_1
      inner join (select  
            83 as c0, 
            ref_16.student_id3 as c1, 
            ref_16.student_id as c2, 
            ref_16.student_id3 as c3
          from 
            students as ref_16
          where ref_16.student_id2 <>
-- 1176911340
 null) as subq_2
      on (subq_1.c0 ^
-- 773319847
 null)
  where (1<>1)), 

jennifer_3 AS (select  
    subq_3.c0 as c0, 
    case when subq_3.c1 is not NULL then subq_3.c0 else subq_3.c0 end
       as c1, 
    subq_3.c1 as c2
  from 
    (select  
          ref_17.ttt as c0, 
          (select student_id4 from students3)
             as c1
        from 
          students3 as ref_17
            inner join students as ref_18
            on ((select student_id from students)
                   /
-- 1884661237
 ref_17.ttt)
        where EXISTS (
          select  
              ref_19.xxxxxxxx as c0, 
              ref_17.student_id4 as c1
            from 
              students3 as ref_19
            where ((1<>1)) 
              or (ref_19.xxxxxxxx <>
-- 1469262009
 ref_18.student_id2))) as subq_3
  where subq_3.c1 is not NULL), 

jennifer_4 AS (select  
    subq_4.c0 as c0, 
    subq_4.c0 as c1, 
    subq_4.c0 as c2, 
    subq_4.c0 as c3, 
    subq_4.c0 as c4
  from 
    (select  
          ref_22.student_id4 as c0
        from 
          students as ref_20
            left join students3 as ref_21
                left join students3 as ref_22
                on (ref_22.student_id4 <=
-- 552473416
 ref_21.ttt)
              left join students3 as ref_23
              on (ref_21.ttt = ref_23.ttt )
            on ((((ref_20.student_id2 &
-- 1411549676
 ref_22.xxxxxxxx) 
                    or (ref_22.xxxxxxxx is not NULL)) 
                  or ((1=1))) 
                and (ref_23.ttt is not NULL))
        where ref_22.student_id4 is not NULL) as subq_4
  where subq_4.c0 is NULL)
select  
    json_valid
-- 1896595622
(
      subq_5.c3) as c0, 
    case when (select xxxxxxxx from students3)
           <=
-- 407487131
 subq_5.c0 then subq_5.c6 else subq_5.c6 end
       as c1, 
    subq_5.c1 as c2, 
    subq_5.c8 as c3, 
    subq_5.c7 as c4, 
    subq_5.c2 as c5, 
    case when case when (EXISTS (
              select  
                  96 as c0, 
                  ref_25.c1 as c1, 
                  ref_25.c0 as c2, 
                  ref_25.c0 as c3, 
                  subq_5.c4 as c4
                from 
                  jennifer_2 as ref_25
                where ((1=1)) 
                  and (null MOD
-- 2002495425
 ref_25.c0))) 
            or (subq_5.c6 is not NULL) then null else null end
           &&
-- 1194953865
 nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then subq_5.c0 else subq_5.c0 end
       as c6, 
    subq_5.c7 as c7, 
    subq_5.c5 as c8, 
    RIGHT
-- 306980108
(
      (select student_id4 from students3)
        ,
      (select ttt from students3)
        ) as c9
  from 
    (select  
          (select student_id4 from students3)
             as c0, 
          ref_24.c1 as c1, 
          ref_24.c0 as c2, 
          ref_24.c0 as c3, 
          ref_24.c0 as c4, 
          ref_24.c0 as c5, 
          ref_24.c0 as c6, 
          ref_24.c1 as c7, 
          ref_24.c1 as c8
        from 
          jennifer_0 as ref_24
        where (ref_24.c0 *
-- 168002245
 null) 
          or ((ref_24.c0 <=
-- 1884167637
 ref_24.c0) 
            or (((ref_24.c1 %
-- 149798315
 null) 
                and ((select xxxxxxxx from students3)
                     OR
-- 2137100237
 (select xxxxxxxx from students3)
                    )) 
              and (ref_24.c1 is NULL)))) as subq_5
  where (1=1)
