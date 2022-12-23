WITH 
jennifer_0 AS (select  
    subq_0.c15 as c0, 
    subq_0.c7 as c1, 
    LTRIM
-- 1144741933
(
      cast(cast(nullif(subq_0.c13,
        subq_0.c2) as INT) as INT)) as c2
  from 
    (select  
          ref_3.xxxxxxxx as c0, 
          85 as c1, 
          ref_0.student_id3 as c2, 
          ref_1.student_id as c3, 
          ref_5.student_id3 as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6, 
          case when (ref_2.xxxxxxxx LIKE
-- 807319332
 ref_4.xxxxxxxx) 
              and (ref_1.student_id2 <
-- 2100251816
 ref_5.student_id) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
             as c7, 
          (select xxxxxxxx from students3)
             as c8, 
          ref_0.student_id3 as c9, 
          cast(nullif(ref_1.student_id,
            ref_0.student_id3) as INT) as c10, 
          ref_5.student_id2 as c11, 
          ref_4.xxxxxxxx as c12, 
          ref_5.student_id3 as c13, 
          ref_4.xxxxxxxx as c14, 
          ref_0.student_id2 as c15, 
          ref_5.student_id2 as c16, 
          ref_5.student_id3 as c17
        from 
          students as ref_0
              left join students as ref_1
              on (ref_1.student_id2 is NULL)
            inner join students3 as ref_2
                  right join students3 as ref_3
                  on ((76 !=
-- 760582799
 (select student_id from students)
                          ) 
                      or (21 <
-- 2100251816
 66))
                inner join students3 as ref_4
                on ((ref_4.xxxxxxxx LIKE
-- 807319332
 ref_3.xxxxxxxx) 
                    and (ref_3.xxxxxxxx is not NULL))
              left join students as ref_5
              on (ref_5.student_id =
-- 1281644146
 ref_5.student_id2)
            on (ref_1.student_id3 LIKE
-- 207222095
 ref_4.xxxxxxxx)
        where (select student_id from students)
             LIKE
-- 207222095
 ref_4.xxxxxxxx) as subq_0
  where subq_0.c16 <>
-- 160245820
 subq_0.c4), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    cast(nullif(subq_1.c0,
      cast(coalesce(subq_1.c1,
        subq_1.c1) as INT)) as INT) as c1, 
    subq_1.c0 as c2
  from 
    (select  
          ref_6.student_id3 as c0, 
          ref_6.student_id2 as c1
        from 
          students as ref_6
        where ref_6.student_id ==
-- 765516336
 ref_6.student_id) as subq_1
  where subq_1.c0 is NULL), 

jennifer_2 AS (select  
    subq_2.c2 as c0, 
    case when subq_2.c1 MOD
-- 63816220
 subq_2.c0 then subq_2.c4 else subq_2.c4 end
       as c1, 
    subq_2.c4 as c2
  from 
    (select  
          ref_7.student_id as c0, 
          ref_7.student_id as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id as c3, 
          case when EXISTS (
              select  
                  ref_8.student_id as c0
                from 
                  students as ref_8
                where ((1<>1)) 
                  and (ref_8.student_id LIKE
-- 4880533
 ref_7.student_id3)) then ref_7.student_id3 else ref_7.student_id3 end
             as c4
        from 
          students as ref_7
        where ref_7.student_id >
-- 1641511058
 ref_7.student_id3) as subq_2
  where subq_2.c1 =
-- 1281644146
 case when subq_2.c4 <=
-- 553596803
 23 then subq_2.c4 else subq_2.c4 end
      ), 

jennifer_3 AS (select  
    subq_3.c3 as c0, 
    subq_3.c5 as c1, 
    subq_3.c4 as c2, 
    subq_3.c4 as c3, 
    subq_3.c4 as c4, 
    subq_3.c8 as c5, 
    subq_3.c0 as c6, 
    subq_3.c9 as c7
  from 
    (select  
          ref_9.student_id2 as c0, 
          ref_9.student_id3 as c1, 
          15 as c2, 
          97 as c3, 
          ref_9.student_id3 as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id as c6, 
          ref_9.student_id2 as c7, 
          ref_9.student_id3 as c8, 
          ref_9.student_id2 as c9, 
          ref_9.student_id2 as c10, 
          ref_9.student_id as c11
        from 
          students as ref_9
        where ((cast(null as TEXT) LIKE
-- 2015196827
 ref_9.student_id2) 
            or (ref_9.student_id LIKE
-- 4880533
 ref_9.student_id)) 
          or ((ref_9.student_id MOD
-- 63816220
 ref_9.student_id3) 
            and (ref_9.student_id3 is not NULL))) as subq_3
  where subq_3.c7 <=
-- 553596803
 subq_3.c5)
select  
    cast(coalesce(case when ((EXISTS (
              select distinct 
                  ref_14.c1 as c0
                from 
                  students3 as ref_20
                where ref_12.student_id3 is not NULL)) 
            and (((((1=1)) 
                  and ((1=1))) 
                or (ref_10.xxxxxxxx is NULL)) 
              and (ref_12.student_id3 MOD
-- 63816220
 ref_16.c2))) 
          or (ref_12.student_id >
-- 1641511058
 ref_12.student_id2) then ref_13.xxxxxxxx else ref_13.xxxxxxxx end
        ,
      ref_15.xxxxxxxx) as TEXT) as c0, 
    case when (1=1) then ref_18.xxxxxxxx else ref_18.xxxxxxxx end
       as c1, 
    ref_11.xxxxxxxx as c2
  from 
    students3 as ref_10
      inner join students3 as ref_11
        left join students as ref_12
            inner join students3 as ref_13
            on (ref_12.student_id3 =
-- 1281644146
 ref_12.student_id2)
          left join jennifer_2 as ref_14
                inner join students3 as ref_15
                on ((1=1))
              inner join jennifer_1 as ref_16
              on (((ref_16.c2 LIKE
-- 207222095
 ref_15.xxxxxxxx) 
                    and (ref_14.c0 <>
-- 160245820
 ref_16.c2)) 
                  and (ref_14.c0 <
-- 2100251816
 ref_14.c2))
            right join jennifer_3 as ref_17
              inner join students3 as ref_18
              on (EXISTS (
                  select  
                      ref_18.xxxxxxxx as c0, 
                      58 as c1, 
                      ref_19.c2 as c2, 
                      ref_18.xxxxxxxx as c3, 
                      ref_18.xxxxxxxx as c4, 
                      ref_17.c6 as c5, 
                      ref_19.c2 as c6
                    from 
                      jennifer_2 as ref_19
                    where 57 is NULL))
            on (ref_18.xxxxxxxx is NULL)
          on (ref_17.c2 is not NULL)
        on (ref_14.c2 <=
-- 553596803
 ref_17.c1)
      on (ref_13.xxxxxxxx is NULL)
  where (98 <=
-- 553596803
 ref_16.c2) 
    or (ref_17.c5 <=
-- 553596803
 ref_14.c0)
