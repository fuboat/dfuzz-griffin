WITH 
jennifer_0 AS (select  
    ref_1.student_id4 as c0
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2
          from 
            students as ref_0
          where null <=
-- 501797827
 null) as subq_0
      inner join students3 as ref_1
        right join students3 as ref_2
        on (ref_2.xxxxxxxx is NULL)
      on (VALUES
-- 1472745083
(
            subq_0.c2) XOR
-- 1523783727
 ref_1.xxxxxxxx)
  where ref_2.ttt OR
-- 1377160374
 ref_2.ttt), 

jennifer_1 AS (select  
    subq_1.c5 as c0, 
    subq_1.c2 as c1, 
    subq_1.c3 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c7 as c5
  from 
    (select  
          ref_3.student_id3 as c0, 
          (select ttt from students3)
             as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id2 as c4, 
          ref_3.student_id3 as c5, 
          ref_3.student_id3 as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id3 as c8
        from 
          students as ref_3
        where null /
-- 968961127
 (select ttt from students3)
            ) as subq_1
  where subq_1.c5 is NULL), 

jennifer_2 AS (select  
    subq_2.c3 as c0, 
    ref_7.student_id3 as c1, 
    (select student_id4 from students3)
       as c2, 
    RADIANS
-- 2045733237
(
      ref_4.student_id) as c3, 
    (select xxxxxxxx from students3)
       as c4, 
    subq_2.c3 as c5, 
    coalesce(subq_2.c0,
      ref_7.student_id3) as c6, 
    subq_2.c2 as c7, 
    ref_7.student_id3 as c8, 
    ref_7.student_id2 as c9, 
    ref_4.student_id as c10
  from 
    students as ref_4
      right join (select  
                ref_5.student_id as c0, 
                ref_5.student_id2 as c1, 
                ref_5.student_id3 as c2, 
                ref_5.student_id2 as c3, 
                ref_5.student_id as c4
              from 
                students as ref_5
              where (ref_5.student_id2 is not NULL) 
                and (EXISTS (
                  select  
                      98 as c0
                    from 
                      students3 as ref_6
                    where ref_6.xxxxxxxx /
-- 350091751
 ref_6.ttt))) as subq_2
          right join students as ref_7
          on (subq_2.c0 = ref_7.student_id )
        right join (select  
              ref_8.student_id as c0
            from 
              students as ref_8
                left join students as ref_9
                on (((select xxxxxxxx from students3)
                         |
-- 574027320
 30) 
                    or (null <>
-- 1944644439
 null))
            where (select ttt from students3)
                 LIKE
-- 1646400734
 (select ttt from students3)
                ) as subq_3
        on ((1<>1))
      on ((1=1))
  where case when subq_2.c4 is not NULL then (select ttt from students3)
         else (select ttt from students3)
         end
       MOD
-- 1821351989
 (select ttt from students3)
      )
select  
    case when ref_13.c7 <>
-- 41453865
 ref_13.c0 then ref_10.c0 else ref_10.c0 end
       as c0, 
    subq_4.c0 as c1, 
    ref_12.c0 as c2, 
    subq_4.c0 as c3, 
    case when (ref_13.c4 <
-- 670272225
 ref_13.c0) 
        and (ref_13.c4 is NULL) then ref_12.c0 else ref_12.c0 end
       as c4, 
    ref_11.c0 as c5, 
    ref_10.c0 as c6, 
    case when (((1=1)) 
          and (ref_10.c0 LIKE
-- 1626136052
 subq_4.c0)) 
        and ((ref_13.c4 >
-- 953483303
 ref_13.c8) 
          or (ref_13.c4 MOD
-- 1456764098
 null)) then (select ttt from students3)
         else (select ttt from students3)
         end
       as c7, 
    JSON_REMOVE
-- 1200706944
(
      ref_13.c4,
      ref_13.c7) as c8, 
    case when subq_4.c0 |
-- 203706802
 ref_13.c8 then concat
-- 628124337
(
        ref_13.c8,
        subq_4.c0) else concat
-- 628124337
(
        ref_13.c8,
        subq_4.c0) end
       as c9, 
    ref_12.c0 as c10, 
    ref_13.c6 as c11, 
    case when ref_13.c4 &
-- 877863828
 ref_12.c0 then subq_4.c0 else subq_4.c0 end
       as c12, 
    case when ref_13.c1 ^
-- 133164871
 ref_13.c4 then ref_10.c0 else ref_10.c0 end
       as c13
  from 
    jennifer_0 as ref_10
        right join jennifer_0 as ref_11
          inner join jennifer_0 as ref_12
            left join jennifer_2 as ref_13
            on ((ref_13.c5 ^
-- 133164871
 ref_13.c4) 
                or (null ||
-- 43768504
 ref_13.c2))
          on ((select student_id2 from students)
                 is not NULL)
        on ((ref_13.c4 <>
-- 1944644439
 ref_13.c4) 
            and (null %
-- 650376838
 null))
      inner join (select  
            ref_14.ttt as c0
          from 
            students3 as ref_14
          where (select xxxxxxxx from students3)
               %
-- 1735477699
 ref_14.xxxxxxxx) as subq_4
      on (EXISTS (
          select  
              ref_11.c0 as c0, 
              subq_4.c0 as c1, 
              subq_4.c0 as c2, 
              ref_11.c0 as c3, 
              ref_12.c0 as c4, 
              ref_13.c4 as c5, 
              ref_12.c0 as c6, 
              subq_4.c0 as c7, 
              ref_10.c0 as c8, 
              ref_15.c0 as c9, 
              ref_10.c0 as c10, 
              ref_10.c0 as c11
            from 
              jennifer_0 as ref_15
            where (1=1)))
  where (subq_4.c0 !=
-- 348132501
 ref_13.c4) 
    and ((EXISTS (
        select  
            subq_4.c0 as c0, 
            ref_10.c0 as c1, 
            ref_11.c0 as c2, 
            ref_10.c0 as c3, 
            (select student_id from students)
               as c4, 
            ref_13.c3 as c5, 
            ref_16.c0 as c6, 
            56 as c7, 
            ref_12.c0 as c8, 
            subq_4.c0 as c9, 
            subq_4.c0 as c10, 
            ref_13.c7 as c11, 
            ref_16.c0 as c12, 
            ref_10.c0 as c13
          from 
            jennifer_0 as ref_16
          where ref_13.c9 &
-- 466805858
 subq_4.c0)) 
      or (ref_13.c4 /
-- 441190821
 ref_12.c0))
