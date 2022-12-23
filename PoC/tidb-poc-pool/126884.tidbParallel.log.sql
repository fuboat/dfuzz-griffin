WITH 
jennifer_0 AS (select  
    4 as c0
  from 
    students as ref_0
      inner join (select  
            ref_3.ttt as c0, 
            ref_2.ttt as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_3.ttt as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_1.student_id3 as c5, 
            ref_1.student_id3 as c6, 
            10 as c7, 
            ref_2.student_id4 as c8
          from 
            students as ref_1
              inner join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
              on (ref_2.student_id4 is NULL)
          where (ref_2.xxxxxxxx XOR
-- 1609388440
 ref_2.ttt) 
            and ((ref_3.student_id4 is not NULL) 
              and (ref_1.student_id2 is not NULL))) as subq_0
      on (ref_0.student_id3 = subq_0.c5 )
  where case when EXISTS (
        select  
            32 as c0
          from 
            students3 as ref_4
              left join students3 as ref_5
              on (((1=1)) 
                  or (subq_0.c7 =
-- 1258679396
 (select xxxxxxxx from students3)
                      ))
          where ref_0.student_id is not NULL) then ref_0.student_id2 else ref_0.student_id2 end
       is not NULL), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1
  from 
    (select  
          ref_6.xxxxxxxx as c0, 
          ref_7.student_id3 as c1, 
          (select student_id4 from students3)
             as c2
        from 
          students3 as ref_6
              right join students as ref_7
              on (ref_6.xxxxxxxx AND
-- 450905597
 ref_6.student_id4)
            inner join students3 as ref_8
            on (ref_6.xxxxxxxx &
-- 1372628965
 ref_6.ttt)
        where ref_6.student_id4 &
-- 1387752912
 JSON_MERGE_PATCH
-- 2022213345
(
            ref_6.ttt,
            ref_8.xxxxxxxx)) as subq_1
  where ((subq_1.c0 is not NULL) 
      and (subq_1.c0 &&
-- 374301398
 subq_1.c0)) 
    or ((subq_1.c1 %
-- 194359979
 case when subq_1.c2 =
-- 1258679396
 subq_1.c0 then case when subq_1.c1 /
-- 1894254715
 subq_1.c1 then null else null end
             else case when subq_1.c1 /
-- 1894254715
 subq_1.c1 then null else null end
             end
          ) 
      and (EXISTS (
        select  
            subq_1.c1 as c0, 
            ref_9.ttt as c1, 
            (select student_id4 from students3)
               as c2
          from 
            students3 as ref_9
          where (((subq_1.c0 <
-- 564101444
 subq_1.c0) 
                or ((subq_1.c2 *
-- 805960462
 ref_9.ttt) 
                  and (((1<>1)) 
                    or (((subq_1.c2 %
-- 1052751783
 ref_9.xxxxxxxx) 
                        and ((1<>1))) 
                      or (subq_1.c1 is not NULL))))) 
              and (subq_1.c0 AND
-- 49003117
 ref_9.xxxxxxxx)) 
            and ((subq_1.c1 <>
-- 2121222210
 subq_1.c0) 
              or ((1<>1))))))), 

jennifer_2 AS (select  
    subq_2.c9 as c0, 
    subq_2.c5 as c1, 
    subq_2.c7 as c2
  from 
    (select  
          ref_10.student_id2 as c0, 
          ref_11.student_id3 as c1, 
          ref_13.student_id3 as c2, 
          ref_12.student_id3 as c3, 
          ref_11.student_id as c4, 
          ref_12.student_id as c5, 
          ref_11.student_id3 as c6, 
          ref_13.student_id as c7, 
          25 as c8, 
          ref_10.student_id3 as c9, 
          ref_13.student_id2 as c10, 
          9 as c11
        from 
          students as ref_10
            right join students as ref_11
                inner join students as ref_12
                on ((select ttt from students3)
                       =
-- 250786360
 (select xxxxxxxx from students3)
                      )
              right join students as ref_13
              on (ref_11.student_id3 ^
-- 1015399722
 null)
            on ((1<>1))
        where null %
-- 687848099
 (select xxxxxxxx from students3)
            ) as subq_2
  where YEARWEEK
-- 1126730225
(
      subq_2.c8,
      (select xxxxxxxx from students3)
        ) is not NULL), 

jennifer_3 AS (select  
    53 as c0, 
    ref_14.student_id4 as c1, 
    subq_3.c3 as c2
  from 
    students3 as ref_14
        left join students as ref_15
        on (ref_15.student_id XOR
-- 823839559
 ref_14.xxxxxxxx)
      left join (select  
              ref_16.student_id4 as c0, 
              ref_16.ttt as c1, 
              ref_16.student_id4 as c2, 
              ref_16.student_id4 as c3, 
              ref_16.ttt as c4, 
              ref_16.student_id4 as c5, 
              ref_16.ttt as c6, 
              (select student_id from students)
                 as c7, 
              ref_16.ttt as c8, 
              ref_16.student_id4 as c9, 
              ref_16.xxxxxxxx as c10, 
              ref_16.student_id4 as c11, 
              ref_16.ttt as c12, 
              ref_16.student_id4 as c13, 
              ref_16.student_id4 as c14, 
              ref_16.xxxxxxxx as c15
            from 
              students3 as ref_16
            where (ref_16.ttt /
-- 1584469756
 ref_16.ttt) 
              or (ref_16.student_id4 =
-- 347018142
 ref_16.ttt)) as subq_3
        left join students as ref_17
          inner join students3 as ref_18
              inner join students as ref_19
              on (ref_18.ttt ^
-- 645457515
 ref_18.xxxxxxxx)
            left join students as ref_20
              right join students as ref_21
              on ((null MOD
-- 1418792081
 null) 
                  or (ref_20.student_id2 !=
-- 1832466348
 (select xxxxxxxx from students3)
                      ))
            on (ref_18.ttt =
-- 250786360
 ref_18.xxxxxxxx)
          on (ref_18.xxxxxxxx *
-- 709018461
 ref_18.xxxxxxxx)
        on (subq_3.c11 = ref_21.student_id )
      on ((1<>1))
  where ref_14.xxxxxxxx >=
-- 41780031
 ref_18.ttt), 

jennifer_4 AS (select  
    subq_4.c6 as c0, 
    (select student_id from students)
       as c1
  from 
    (select  
          ref_23.student_id3 as c0, 
          ref_24.student_id2 as c1, 
          ref_22.student_id4 as c2, 
          ref_22.student_id4 as c3, 
          ref_23.student_id as c4, 
          80 as c5, 
          ref_22.xxxxxxxx as c6, 
          ref_22.ttt as c7, 
          ref_23.student_id2 as c8, 
          ref_22.student_id4 as c9
        from 
          students3 as ref_22
              left join students as ref_23
              on (ref_23.student_id >=
-- 1222609302
 ref_23.student_id2)
            left join students as ref_24
            on (ref_22.ttt =
-- 250786360
 ref_22.xxxxxxxx)
        where ref_22.xxxxxxxx AND
-- 1152247220
 ref_22.ttt) as subq_4
  where (select student_id4 from students3)
       >=
-- 1222609302
 subq_4.c5)
select  
    nullif(subq_5.c4,
      subq_5.c4) as c0, 
    subq_5.c3 as c1, 
    subq_5.c2 as c2, 
    subq_5.c1 as c3
  from 
    (select  
          ref_25.student_id2 as c0, 
          ref_27.student_id as c1, 
          ref_27.student_id3 as c2, 
          ref_28.c0 as c3, 
          DATE
-- 1994413589
(
            (select ttt from students3)
              ) as c4, 
          ref_25.student_id2 as c5
        from 
          students as ref_25
            left join jennifer_1 as ref_26
              right join students as ref_27
                right join jennifer_0 as ref_28
                on (EXISTS (
                    select  
                        ref_28.c0 as c0, 
                        ref_29.student_id as c1, 
                        (select student_id2 from students)
                           as c2, 
                        (select xxxxxxxx from students3)
                           as c3, 
                        ref_29.student_id as c4, 
                        ref_27.student_id3 as c5, 
                        ref_28.c0 as c6, 
                        ref_27.student_id as c7
                      from 
                        students as ref_29
                      where null |
-- 1348421476
 (select xxxxxxxx from students3)
                          ))
              on (ref_28.c0 LIKE
-- 1388748132
 ref_28.c0)
            on (ref_25.student_id = ref_27.student_id )
        where ((1=1)) 
          and ((ref_26.c0 AND
-- 1198035466
 (select ttt from students3)
                ) 
            or (ref_26.c1 is not NULL))) as subq_5
  where (coalesce(null,
        (select ttt from students3)
          ) MOD
-- 1418792081
 json_object
-- 1229177716
(
        subq_5.c1,
        VALUES
-- 1037112727
(
          subq_5.c1))) 
    or (subq_5.c2 MOD
-- 1990185898
 subq_5.c0)
