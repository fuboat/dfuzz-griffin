WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    (select student_id4 from students3)
       as c1
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3
        from 
          students as ref_0
        where (ref_0.student_id &&
-- 1194953865
 null) 
          and (((null =
-- 711645630
 (select xxxxxxxx from students3)
                  ) 
              and (((select ttt from students3)
                     XOR
-- 309198987
 (select ttt from students3)
                    ) 
                or (EXISTS (
                  select  
                      ref_1.xxxxxxxx as c0
                    from 
                      students3 as ref_1
                    where ref_1.ttt LIKE
-- 1387036159
 ref_1.xxxxxxxx)))) 
            or ((ref_0.student_id <
-- 1398295499
 (select ttt from students3)
                  ) 
              or ((select ttt from students3)
                   %
-- 2089018456
 ref_0.student_id3)))) as subq_0
  where coalesce((select ttt from students3)
        ,
      coalesce(MOD
-- 2119389304
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c2),
        null)) >=
-- 282828202
 null), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    case when (((select xxxxxxxx from students3)
               >=
-- 364686248
 subq_1.c0) 
          and ((select xxxxxxxx from students3)
               &
-- 855636226
 (select student_id from students)
              )) 
        or (null *
-- 1869470124
 case when (select student_id from students)
                 XOR
-- 478034945
 (select student_id4 from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) then subq_1.c0 else subq_1.c0 end
       as c2, 
    (select ttt from students3)
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8
  from 
    (select  
          ref_2.ttt as c0
        from 
          students3 as ref_2
            right join students as ref_3
            on (ref_2.xxxxxxxx <=
-- 201305624
 ref_2.ttt)
        where (ref_2.xxxxxxxx <>
-- 1065103348
 null) 
          and (ref_2.xxxxxxxx LIKE
-- 561717988
 ref_2.xxxxxxxx)) as subq_1
  where (subq_1.c0 is NULL) 
    or (case when ((null XOR
-- 37487770
 (select student_id4 from students3)
                ) 
            and ((1=1))) 
          and ((select student_id from students)
               LIKE
-- 1328104339
 subq_1.c0) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         >
-- 964445884
 MAKE_SET
-- 1130543363
(
        case when ((select student_id from students)
                 *
-- 1760243555
 null) 
            or (EXISTS (
              select  
                  ref_4.student_id4 as c0, 
                  ref_4.student_id4 as c1, 
                  (select student_id2 from students)
                     as c2, 
                  subq_1.c0 as c3, 
                  (select ttt from students3)
                     as c4, 
                  subq_1.c0 as c5, 
                  subq_1.c0 as c6, 
                  (select student_id2 from students)
                     as c7, 
                  ref_4.xxxxxxxx as c8
                from 
                  students3 as ref_4
                where (ref_4.ttt <>
-- 7684930
 subq_1.c0) 
                  and ((EXISTS (
                      select  
                          subq_1.c0 as c0, 
                          subq_1.c0 as c1
                        from 
                          students3 as ref_5
                        where ref_4.student_id4 <
-- 1272469786
 ref_4.xxxxxxxx)) 
                    and (subq_1.c0 is NULL)))) then (select student_id from students)
             else (select student_id from students)
             end
          ,
        (select student_id from students)
          ))), 

jennifer_2 AS (select  
    subq_2.c1 as c0
  from 
    (select  
          ref_6.ttt as c0, 
          ref_6.xxxxxxxx as c1, 
          ref_7.xxxxxxxx as c2, 
          ref_7.ttt as c3, 
          ref_8.student_id2 as c4, 
          ref_7.ttt as c5, 
          ref_7.student_id4 as c6
        from 
          students3 as ref_6
            right join students3 as ref_7
              inner join students as ref_8
              on (ref_7.xxxxxxxx XOR
-- 1826620483
 ref_7.ttt)
            on (ref_6.student_id4 = ref_7.student_id4 )
        where ref_7.student_id4 |
-- 628974580
 ref_7.student_id4) as subq_2
  where EXISTS (
    select  
        ref_10.student_id3 as c0, 
        ref_10.student_id2 as c1, 
        ref_10.student_id as c2, 
        case when ref_9.xxxxxxxx is NULL then subq_2.c0 else subq_2.c0 end
           as c3, 
        subq_2.c4 as c4
      from 
        students3 as ref_9
          inner join students as ref_10
          on (ref_9.student_id4 = ref_10.student_id )
      where ref_10.student_id =
-- 697517721
 subq_2.c3)), 

jennifer_3 AS (select  
    subq_3.c3 as c0, 
    case when (select student_id4 from students3)
           is NULL then subq_3.c4 else subq_3.c4 end
       as c1, 
    subq_3.c4 as c2, 
    subq_3.c0 as c3, 
    ascii
-- 1818868837
(
      nullif(null,
        AES_DECRYPT
-- 1981208324
(
          subq_3.c3,
          subq_3.c1))) as c4, 
    (select ttt from students3)
       as c5, 
    subq_3.c4 as c6, 
    subq_3.c1 as c7, 
    subq_3.c5 as c8
  from 
    (select  
          ref_11.student_id as c0, 
          ref_11.student_id2 as c1, 
          100 as c2, 
          ref_13.student_id4 as c3, 
          ref_14.student_id2 as c4, 
          ref_12.student_id4 as c5, 
          33 as c6
        from 
          students as ref_11
            inner join students3 as ref_12
              left join students3 as ref_13
                right join students as ref_14
                on ((1<>1))
              on (ref_13.xxxxxxxx >=
-- 1280321648
 ref_14.student_id3)
            on (ref_14.student_id MOD
-- 1586903190
 ref_13.xxxxxxxx)
        where EXISTS (
          select  
              ref_15.student_id4 as c0, 
              (select ttt from students3)
                 as c1, 
              ref_14.student_id2 as c2, 
              ref_12.xxxxxxxx as c3
            from 
              students3 as ref_15
            where ref_15.ttt /
-- 1186452551
 ref_12.xxxxxxxx)) as subq_3
  where ((null OR
-- 1505193512
 null) 
      or (subq_3.c0 is NULL)) 
    or ((null /
-- 1597322404
 subq_3.c5) 
      or (subq_3.c4 &&
-- 1194953865
 case when null /
-- 1597322404
 subq_3.c5 then (select ttt from students3)
             else (select ttt from students3)
             end
          )))
select  
    (select student_id4 from students3)
       as c0, 
    subq_5.c0 as c1, 
    subq_5.c6 as c2, 
    subq_5.c4 as c3, 
    subq_4.c0 as c4, 
    subq_5.c0 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_5.c1 as c7, 
    subq_4.c0 as c8
  from 
    (select  
            ref_16.student_id3 as c0
          from 
            students as ref_16
          where (ref_16.student_id is NULL) 
            and (ref_16.student_id2 ||
-- 1215828993
 (select xxxxxxxx from students3)
                )) as subq_4
      left join (select  
            ref_17.student_id2 as c0, 
            ref_17.student_id as c1, 
            50 as c2, 
            ref_17.student_id as c3, 
            ref_18.student_id2 as c4, 
            ref_17.student_id2 as c5, 
            ref_17.student_id2 as c6, 
            ref_17.student_id2 as c7, 
            ref_18.student_id2 as c8
          from 
            students as ref_17
              inner join students as ref_18
              on ((((select ttt from students3)
                         MOD
-- 1402961682
 ref_18.student_id2) 
                    or (((1<>1)) 
                      and (ref_17.student_id |
-- 1707746139
 null))) 
                  or (ref_18.student_id3 is not NULL))
          where ref_17.student_id is NULL) as subq_5
      on (null <>
-- 1856669179
 subq_5.c2)
  where DATEDIFF
-- 1608959295
(
      subq_5.c5,
      nullif(null,
        (select ttt from students3)
          )) *
-- 1869470124
 nullif(case when null <>
-- 1856669179
 (select student_id4 from students3)
             then coalesce(VALUES
-- 1449508341
(
            subq_4.c0),
          (select xxxxxxxx from students3)
            ) else coalesce(VALUES
-- 1449508341
(
            subq_4.c0),
          (select xxxxxxxx from students3)
            ) end
        ,
      null)
