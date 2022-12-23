WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    nullif(subq_0.c0,
      subq_0.c0) as c2, 
    case when subq_0.c0 &&
-- 269455306
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
       as c3, 
    34 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9, 
    case when subq_0.c1 ||
-- 1725138377
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       as c10, 
    subq_0.c0 as c11, 
    case when subq_0.c1 <>
-- 1876855542
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       as c12, 
    subq_0.c1 as c13, 
    subq_0.c1 as c14, 
    subq_0.c0 as c15, 
    subq_0.c1 as c16, 
    subq_0.c1 as c17, 
    subq_0.c0 as c18
  from 
    (select  
          JSON_VALID
-- 1954784284
(
            ref_2.ttt) as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_0
            left join students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id2 is not NULL)
            on (ref_0.student_id = ref_2.student_id4 )
        where ref_2.ttt <
-- 706043324
 ref_2.ttt) as subq_0
  where (1=1)), 

jennifer_1 AS (select  
    nullif(ref_5.student_id3,
      ref_12.student_id2) as c0, 
    ref_5.student_id3 as c1, 
    nullif(ref_8.student_id3,
      ref_6.student_id2) as c2, 
    ref_11.ttt as c3, 
    ref_6.student_id3 as c4
  from 
    students3 as ref_3
        right join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id as c1, 
                ref_4.student_id2 as c2, 
                (select student_id3 from students)
                   as c3
              from 
                students as ref_4
              where (ref_4.student_id3 =
-- 555996658
 ref_4.student_id2) 
                or (ref_4.student_id3 is NULL)) as subq_1
          inner join students as ref_5
          on (subq_1.c3 = ref_5.student_id )
        on (ref_5.student_id2 <>
-- 1876855542
 ref_5.student_id2)
      inner join students as ref_6
          inner join students as ref_7
              left join students as ref_8
                inner join students3 as ref_9
                on (ref_9.student_id4 is NULL)
              on (ref_7.student_id2 = ref_9.student_id4 )
            inner join students as ref_10
              left join students3 as ref_11
              on ((ref_11.ttt >=
-- 950390868
 ref_11.student_id4) 
                  or (ref_11.ttt !=
-- 1957747793
 ref_10.student_id))
            on (ref_7.student_id = ref_11.student_id4 )
          on ((ref_9.xxxxxxxx =
-- 337739299
 ref_9.xxxxxxxx) 
              and ((1<>1)))
        left join students as ref_12
        on (((1<>1)) 
            or (ref_11.ttt !=
-- 1804289383
 null))
      on (ref_11.ttt is NULL)
  where ((select xxxxxxxx from students3)
         ^
-- 371653516
 ref_9.ttt) 
    or (ref_11.xxxxxxxx &
-- 317097467
 ref_11.xxxxxxxx))
select  
    ref_13.c4 as c0, 
    ref_15.c4 as c1
  from 
    jennifer_1 as ref_13
            inner join jennifer_1 as ref_14
            on (ref_13.c0 = ref_14.c0 )
          inner join jennifer_1 as ref_15
            inner join students as ref_16
            on ((null >=
-- 1750003033
 null) 
                or (ref_16.student_id2 MOD
-- 696947386
 (select xxxxxxxx from students3)
                    ))
          on (ref_13.c2 = ref_16.student_id )
        right join jennifer_0 as ref_17
        on (ref_17.c2 =
-- 195740084
 ref_14.c3)
      inner join jennifer_0 as ref_18
        left join jennifer_1 as ref_19
        on (null LIKE
-- 1081174232
 ref_18.c3)
      on (ref_14.c1 = ref_18.c0 )
  where case when (ref_14.c2 LIKE
-- 561717988
 ref_17.c15) 
        or (ref_18.c1 *
-- 8936987
 ref_18.c13) then case when VALUES
-- 1612071710
(
            ref_18.c17) |
-- 991810563
 ref_17.c15 then ref_17.c18 else ref_17.c18 end
         else case when VALUES
-- 1612071710
(
            ref_18.c17) |
-- 991810563
 ref_17.c15 then ref_17.c18 else ref_17.c18 end
         end
       &
-- 317097467
 (select xxxxxxxx from students3)
      
