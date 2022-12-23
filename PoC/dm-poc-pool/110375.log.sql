WITH 
jennifer_0 AS (select  
    ref_1.student_id as c0, 
    ref_4.xxxxxxxx as c1, 
    ref_4.xxxxxxxx as c2, 
    ref_3.xxxxxxxx as c3, 
    ref_4.xxxxxxxx as c4, 
    ref_3.xxxxxxxx as c5, 
    subq_0.c2 as c6
  from 
    (select  
            ref_0.student_id3 as c0, 
            96 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where (1=1)) as subq_0
      inner join students as ref_1
              left join students as ref_2
              on ((ref_2.student_id2 is not NULL) 
                  or (ref_2.student_id is not NULL))
            inner join students3 as ref_3
            on ((ref_1.student_id2 >
-- 491233950
 ref_1.student_id2) 
                or (ref_2.student_id2 <=
-- 648336313
 ref_1.student_id3))
          left join students3 as ref_4
          on ((select xxxxxxxx from students3)
                 is not NULL)
        inner join students as ref_5
        on (ref_3.xxxxxxxx LIKE
-- 408066975
 ref_2.student_id)
      on (subq_0.c2 = ref_2.student_id )
  where subq_0.c0 ==
-- 16949023
 ref_2.student_id2), 

jennifer_1 AS (select  
    subq_1.c3 as c0, 
    subq_1.c0 as c1, 
    subq_1.c3 as c2, 
    subq_1.c2 as c3, 
    case when (1<>1) then subq_1.c3 else subq_1.c3 end
       as c4, 
    REGEXP_SUBSTR
-- 160256975
(
      cast(71 as INT),
      cast(subq_1.c3 as TEXT)) as c5, 
    subq_1.c0 as c6, 
    subq_1.c1 as c7, 
    subq_1.c3 as c8, 
    subq_1.c2 as c9, 
    subq_1.c2 as c10, 
    subq_1.c1 as c11, 
    1 as c12
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_7.xxxxxxxx as c1, 
          ref_7.xxxxxxxx as c2, 
          ref_7.xxxxxxxx as c3
        from 
          students3 as ref_6
            right join students3 as ref_7
              right join students as ref_8
              on (ref_8.student_id is NULL)
            on ((ref_8.student_id2 <>
-- 944376647
 ref_8.student_id3) 
                and ((ref_8.student_id is NULL) 
                  and ((ref_8.student_id2 >=
-- 977233336
 ref_8.student_id3) 
                    and (ref_8.student_id2 <=
-- 648336313
 ref_8.student_id2))))
        where EXISTS (
          select  
              44 as c0, 
              ref_7.xxxxxxxx as c1, 
              ref_7.xxxxxxxx as c2, 
              ref_8.student_id2 as c3, 
              ref_7.xxxxxxxx as c4
            from 
              students3 as ref_9
            where (ref_8.student_id2 MOD
-- 1557777389
 ref_8.student_id2) 
              and (ref_8.student_id >
-- 491233950
 ref_8.student_id))) as subq_1
  where ((select student_id from students)
         >=
-- 977233336
 case when subq_1.c0 LIKE
-- 408066975
 (select student_id from students)
             then case when (select student_id from students)
               !=
-- 581263655
 (select student_id from students)
               then 92 else 92 end
           else case when (select student_id from students)
               !=
-- 581263655
 (select student_id from students)
               then 92 else 92 end
           end
        ) 
    or (((1=1)) 
      and ((select student_id from students)
           >
-- 491233950
 (select student_id from students)
          ))), 

jennifer_2 AS (select  
    ref_10.student_id2 as c0
  from 
    students as ref_10
  where (ref_10.student_id >=
-- 977233336
 ref_10.student_id2) 
    or (EXISTS (
      select  
          ref_15.xxxxxxxx as c0, 
          ref_14.student_id2 as c1, 
          95 as c2, 
          ref_14.student_id3 as c3, 
          ref_15.xxxxxxxx as c4, 
          ref_15.xxxxxxxx as c5, 
          ref_11.student_id2 as c6, 
          ref_14.student_id3 as c7, 
          ref_14.student_id2 as c8, 
          ref_10.student_id3 as c9, 
          ref_13.xxxxxxxx as c10, 
          ref_12.student_id3 as c11
        from 
          students as ref_11
            left join students as ref_12
                  inner join students3 as ref_13
                  on (ref_13.xxxxxxxx LIKE
-- 856007619
 ref_13.xxxxxxxx)
                left join students as ref_14
                on (ref_12.student_id3 = ref_14.student_id )
              inner join students3 as ref_15
              on (ref_12.student_id LIKE
-- 22817733
 ref_15.xxxxxxxx)
            on ((ref_12.student_id is NULL) 
                and ((ref_12.student_id2 is not NULL) 
                  and (ref_12.student_id3 ==
-- 16949023
 ref_11.student_id2)))
        where ref_13.xxxxxxxx is NULL))), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_16.xxxxxxxx as c0, 
                  ref_16.xxxxxxxx as c1
                from 
                  students3 as ref_18
                where (select student_id from students)
                     LIKE
-- 22817733
 ref_17.xxxxxxxx) then ref_17.xxxxxxxx else ref_17.xxxxxxxx end
             as c0, 
          ref_17.xxxxxxxx as c1
        from 
          students3 as ref_16
            right join students3 as ref_17
            on ((select student_id from students)
                   !=
-- 581263655
 (select student_id from students)
                  )
        where (select student_id from students)
             LIKE
-- 22817733
 ref_16.xxxxxxxx) as subq_2
  where case when subq_2.c1 is not NULL then case when subq_2.c0 is not NULL then case when (select student_id from students)
               >=
-- 977233336
 91 then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) end
           else case when (select student_id from students)
               >=
-- 977233336
 91 then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) end
           end
         else case when subq_2.c0 is not NULL then case when (select student_id from students)
               >=
-- 977233336
 91 then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) end
           else case when (select student_id from students)
               >=
-- 977233336
 91 then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as INT) end
           end
         end
       LIKE
-- 11775386
 case when (1=1) then case when ((43 LIKE
-- 11775386
 23) 
            or (85 <
-- 119031355
 95)) 
          and (EXISTS (
            select  
                subq_2.c0 as c0
              from 
                students3 as ref_19
              where (31 <=
-- 648336313
 (select student_id from students)
                    ) 
                and (77 <>
-- 944376647
 (select student_id from students)
                    ))) then (select student_id from students)
           else (select student_id from students)
           end
         else case when ((43 LIKE
-- 11775386
 23) 
            or (85 <
-- 119031355
 95)) 
          and (EXISTS (
            select  
                subq_2.c0 as c0
              from 
                students3 as ref_19
              where (31 <=
-- 648336313
 (select student_id from students)
                    ) 
                and (77 <>
-- 944376647
 (select student_id from students)
                    ))) then (select student_id from students)
           else (select student_id from students)
           end
         end
      ), 

jennifer_4 AS (select  
    ref_20.student_id2 as c0, 
    UNHEX
-- 1171747414
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c1, 
    ref_20.student_id3 as c2, 
    ref_20.student_id2 as c3
  from 
    students as ref_20
  where ref_20.student_id3 is NULL)
select  
    cast(coalesce(ref_28.c1,
      ref_21.c1) as TEXT) as c0
  from 
    jennifer_0 as ref_21
        right join students3 as ref_22
            inner join jennifer_1 as ref_23
            on ((select student_id2 from students)
                   is not NULL)
          right join students as ref_24
            inner join jennifer_4 as ref_25
            on (ref_24.student_id = ref_25.c0 )
          on (ref_25.c2 <
-- 119031355
 89)
        on ((EXISTS (
              select  
                  ref_25.c1 as c0, 
                  ref_24.student_id3 as c1, 
                  ref_25.c0 as c2, 
                  ref_23.c3 as c3, 
                  ref_25.c3 as c4, 
                  ref_22.xxxxxxxx as c5, 
                  ref_26.c0 as c6, 
                  93 as c7
                from 
                  jennifer_4 as ref_26
                where EXISTS (
                  select  
                      ref_25.c0 as c0, 
                      ref_26.c2 as c1, 
                      ref_26.c1 as c2, 
                      (select student_id3 from students)
                         as c3, 
                      ref_23.c3 as c4
                    from 
                      students3 as ref_27
                    where ref_26.c0 <=
-- 648336313
 ref_24.student_id3))) 
            or (ref_23.c12 LIKE
-- 11775386
 ref_21.c6))
      inner join jennifer_3 as ref_28
        inner join (select  
              ref_29.c0 as c0, 
              ref_29.c0 as c1, 
              ref_29.c3 as c2, 
              ref_29.c0 as c3, 
              ref_29.c3 as c4, 
              ref_29.c1 as c5, 
              ref_29.c2 as c6, 
              ref_29.c3 as c7, 
              ref_29.c1 as c8, 
              ref_29.c3 as c9
            from 
              jennifer_4 as ref_29
            where ref_29.c2 is not NULL) as subq_3
        on ((1<>1))
      on (ref_21.c0 >
-- 491233950
 66)
  where ref_24.student_id MOD
-- 1557777389
 ref_23.c5
