WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when (1<>1) then subq_0.c0 else subq_0.c0 end
       as c1, 
    47 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    case when ((((1=1)) 
            and (((select ttt from students3)
                   AND
-- 2144167240
 null) 
              or (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0
                  from 
                    students3 as ref_1
                  where subq_0.c0 |
-- 1144177501
 ref_1.ttt)))) 
          and ((1<>1))) 
        and (((((select xxxxxxxx from students3)
                   !=
-- 141399827
 (select xxxxxxxx from students3)
                  ) 
              or ((select xxxxxxxx from students3)
                   *
-- 1469055179
 subq_0.c0)) 
            and (EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  ref_2.student_id4 as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c0 as c3
                from 
                  students3 as ref_2
                where ref_2.ttt is not NULL))) 
          or (subq_0.c0 OR
-- 1215817075
 subq_0.c0)) then case when subq_0.c0 <>
-- 638204839
 (select student_id4 from students3)
             then (select student_id2 from students)
           else (select student_id2 from students)
           end
         else case when subq_0.c0 <>
-- 638204839
 (select student_id4 from students3)
             then (select student_id2 from students)
           else (select student_id2 from students)
           end
         end
       as c5, 
    subq_0.c0 as c6
  from 
    (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx XOR
-- 1440489911
 ref_0.student_id4) as subq_0
  where JSON_ARRAY
-- 2007550385
(
      subq_0.c0,
      case when (select xxxxxxxx from students3)
             <>
-- 1500005884
 null then coalesce(null,
          (select ttt from students3)
            ) else coalesce(null,
          (select ttt from students3)
            ) end
        ) %
-- 446255756
 case when EXISTS (
        select  
            ref_3.student_id4 as c0, 
            subq_0.c0 as c1
          from 
            students3 as ref_3
          where subq_0.c0 XOR
-- 2103995154
 ref_3.xxxxxxxx) then subq_0.c0 else subq_0.c0 end
      ), 

jennifer_1 AS (select  
    POWER
-- 1719184738
(
      DAY
-- 1693074473
(
        ref_4.student_id),
      case when (null /
-- 145142792
 ref_5.student_id3) 
          or ((select ttt from students3)
               AND
-- 822335302
 (select xxxxxxxx from students3)
              ) then case when (null >
-- 1987521497
 (select ttt from students3)
                ) 
            and (ref_5.student_id2 is NULL) then null else null end
           else case when (null >
-- 1987521497
 (select ttt from students3)
                ) 
            and (ref_5.student_id2 is NULL) then null else null end
           end
        ) as c0
  from 
    students as ref_4
      inner join students as ref_5
      on (ref_5.student_id OR
-- 1215817075
 ref_4.student_id3)
  where (null %
-- 291660503
 case when null &
-- 180452320
 null then case when null <=
-- 1900337754
 ref_5.student_id then case when (select student_id3 from students)
                 is NULL then null else null end
             else case when (select student_id3 from students)
                 is NULL then null else null end
             end
           else case when null <=
-- 1900337754
 ref_5.student_id then case when (select student_id3 from students)
                 is NULL then null else null end
             else case when (select student_id3 from students)
                 is NULL then null else null end
             end
           end
        ) 
    and (nullif(80,
        ref_4.student_id2) ||
-- 572515463
 case when ((null =
-- 1385268502
 null) 
            and ((select ttt from students3)
                 !=
-- 1835707304
 (select ttt from students3)
                )) 
          or (((1<>1)) 
            or (EXISTS (
              select  
                  ref_4.student_id3 as c0, 
                  ref_6.student_id2 as c1, 
                  ref_5.student_id3 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_5.student_id3 as c4, 
                  ref_5.student_id2 as c5, 
                  ref_4.student_id as c6, 
                  ref_4.student_id3 as c7
                from 
                  students as ref_6
                where ref_6.student_id2 &&
-- 487986777
 ref_6.student_id2))) then JSON_OBJECT
-- 1249350256
(
          (select xxxxxxxx from students3)
            ,
          ref_5.student_id3) else JSON_OBJECT
-- 1249350256
(
          (select xxxxxxxx from students3)
            ,
          ref_5.student_id3) end
        )), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select distinct 
          ref_7.student_id4 as c0, 
          ref_7.ttt as c1
        from 
          students3 as ref_7
        where ref_7.ttt *
-- 1320277392
 ref_7.student_id4) as subq_1
  where SIN
-- 1317422721
(
      BIT_LENGTH
-- 156630098
(
        (select xxxxxxxx from students3)
          )) MOD
-- 1425046326
 null), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_3.c9 as c1, 
    subq_3.c5 as c2, 
    subq_2.c0 as c3, 
    subq_3.c1 as c4, 
    subq_3.c5 as c5, 
    subq_2.c0 as c6, 
    subq_3.c10 as c7
  from 
    (select  
            ref_8.student_id4 as c0
          from 
            students3 as ref_8
          where (ref_8.xxxxxxxx =
-- 1547586952
 ref_8.student_id4) 
            or (ref_8.xxxxxxxx ||
-- 267975998
 ref_8.ttt)) as subq_2
      right join (select  
            ref_9.student_id3 as c0, 
            81 as c1, 
            ref_9.student_id2 as c2, 
            ref_9.student_id2 as c3, 
            ref_9.student_id2 as c4, 
            ref_9.student_id3 as c5, 
            ref_9.student_id3 as c6, 
            ref_9.student_id as c7, 
            ref_9.student_id3 as c8, 
            ref_9.student_id3 as c9, 
            ref_9.student_id2 as c10, 
            ref_9.student_id2 as c11, 
            ref_9.student_id as c12, 
            ref_9.student_id as c13, 
            ref_9.student_id as c14, 
            ref_9.student_id3 as c15, 
            ref_9.student_id as c16, 
            ref_9.student_id2 as c17, 
            ref_9.student_id2 as c18, 
            ref_9.student_id2 as c19, 
            (select student_id2 from students)
               as c20
          from 
            students as ref_9
          where null !=
-- 1835707304
 null) as subq_3
      on (subq_2.c0 = subq_3.c0 )
  where subq_3.c3 <=
-- 462761744
 subq_3.c7)
select  
    (select student_id3 from students)
       as c0, 
    ref_20.ttt as c1, 
    ref_10.xxxxxxxx as c2, 
    ref_18.c0 as c3, 
    ref_19.c6 as c4, 
    ref_15.student_id as c5, 
    ref_11.student_id3 as c6, 
    (select student_id from students)
       as c7, 
    case when (ref_12.xxxxxxxx ^
-- 1895340127
 (select ttt from students3)
            ) 
        or (ref_17.c5 is NULL) then ref_18.c1 else ref_18.c1 end
       as c8, 
    ref_11.student_id as c9, 
    ref_15.student_id3 as c10, 
    ref_19.c0 as c11, 
    subq_5.c1 as c12, 
    ref_20.student_id4 as c13, 
    ref_12.xxxxxxxx as c14
  from 
    students3 as ref_10
            inner join students as ref_11
              left join students3 as ref_12
              on ((1<>1))
            on (ref_12.xxxxxxxx &&
-- 329711190
 ref_10.ttt)
          inner join (select  
                ref_14.xxxxxxxx as c0
              from 
                students3 as ref_13
                  inner join students3 as ref_14
                  on (ref_13.student_id4 ||
-- 572515463
 ref_13.xxxxxxxx)
              where ref_14.xxxxxxxx is not NULL) as subq_4
          on (subq_4.c0 MOD
-- 1375496790
 ref_11.student_id3)
        inner join students as ref_15
        on (ref_10.student_id4 = ref_15.student_id )
      left join (select  
              ref_16.c0 as c0, 
              ref_16.c1 as c1, 
              ref_16.c1 as c2, 
              ref_16.c0 as c3, 
              57 as c4, 
              ref_16.c0 as c5
            from 
              jennifer_2 as ref_16
            where (ref_16.c0 is not NULL) 
              or ((1=1))) as subq_5
        right join jennifer_0 as ref_17
          inner join jennifer_2 as ref_18
            left join jennifer_0 as ref_19
                right join students3 as ref_20
                on (ref_19.c4 = ref_20.student_id4 )
              inner join students3 as ref_21
              on (ref_21.student_id4 %
-- 1336601282
 ref_20.ttt)
            on (EXISTS (
                select  
                    ref_19.c2 as c0, 
                    ref_19.c0 as c1
                  from 
                    jennifer_2 as ref_22
                  where ref_22.c0 is NULL))
          on (((1=1)) 
              and (ref_20.ttt <>
-- 1883563305
 ref_17.c1))
        on (ref_20.ttt OR
-- 197854369
 ref_20.ttt)
      on (ref_10.ttt AND
-- 2144167240
 (select ttt from students3)
            )
  where ref_12.ttt =
-- 2084271978
 VALUES
-- 698778155
(
      ref_21.ttt)
