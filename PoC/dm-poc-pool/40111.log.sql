WITH 
jennifer_0 AS (select  
    case when subq_0.c3 >=
-- 756459200
 case when EXISTS (
            select  
                subq_0.c7 as c0, 
                subq_0.c0 as c1, 
                ref_5.student_id as c2, 
                ref_5.student_id2 as c3, 
                subq_0.c3 as c4, 
                ref_5.student_id2 as c5, 
                ref_5.student_id as c6, 
                ref_5.student_id as c7, 
                subq_0.c0 as c8, 
                19 as c9, 
                ref_5.student_id as c10, 
                subq_0.c5 as c11, 
                ref_5.student_id2 as c12, 
                subq_0.c3 as c13
              from 
                students as ref_5
              where (select student_id from students)
                   is not NULL) then subq_0.c6 else subq_0.c6 end
           then subq_0.c5 else subq_0.c5 end
       as c0, 
    81 as c1, 
    subq_0.c6 as c2
  from 
    (select  
          ref_4.student_id as c0, 
          90 as c1, 
          ref_4.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id as c6, 
          ref_2.student_id2 as c7, 
          ref_3.student_id as c8
        from 
          students as ref_0
                inner join students as ref_1
                  left join students as ref_2
                  on (ref_2.student_id <=
-- 732840718
 ref_2.student_id)
                on (ref_0.student_id = ref_1.student_id )
              right join students as ref_3
              on (ref_1.student_id = ref_3.student_id )
            inner join students as ref_4
            on (ref_4.student_id2 LIKE
-- 1133480685
 ref_1.student_id)
        where ref_4.student_id is NULL) as subq_0
  where EXISTS (
    select  
        ref_6.student_id as c0
      from 
        students as ref_6
          inner join students as ref_7
          on ((1=1))
      where subq_0.c4 !=
-- 1101902255
 subq_0.c0)), 

jennifer_1 AS (select  
    ref_19.student_id2 as c0, 
    ref_19.student_id2 as c1, 
    cast(coalesce(ref_13.student_id2,
      ref_12.student_id2) as TEXT) as c2, 
    ref_13.student_id as c3, 
    ref_12.student_id2 as c4
  from 
    students as ref_8
      inner join students as ref_9
          inner join students as ref_10
            right join students as ref_11
            on (((1=1)) 
                or ((ref_10.student_id <=
-- 732840718
 ref_11.student_id) 
                  or (ref_10.student_id LIKE
-- 790685205
 ref_10.student_id)))
          on (ref_11.student_id <=
-- 732840718
 ref_10.student_id)
        left join students as ref_12
            inner join students as ref_13
              left join students as ref_14
              on ((1<>1))
            on ((1=1))
          inner join students as ref_15
              inner join students as ref_16
              on (EXISTS (
                  select  
                      ref_15.student_id as c0
                    from 
                      students as ref_17
                    where (ref_16.student_id LIKE
-- 790685205
 ref_15.student_id) 
                      or ((EXISTS (
                          select  
                              ref_16.student_id as c0, 
                              ref_17.student_id2 as c1, 
                              ref_18.student_id2 as c2, 
                              ref_17.student_id as c3, 
                              ref_18.student_id2 as c4, 
                              ref_15.student_id2 as c5, 
                              ref_16.student_id2 as c6, 
                              ref_17.student_id2 as c7, 
                              ref_15.student_id as c8, 
                              ref_17.student_id as c9, 
                              ref_17.student_id as c10, 
                              ref_15.student_id as c11, 
                              ref_18.student_id2 as c12, 
                              ref_16.student_id as c13, 
                              (select student_id2 from students)
                                 as c14, 
                              ref_15.student_id as c15, 
                              ref_18.student_id2 as c16, 
                              ref_16.student_id2 as c17, 
                              ref_17.student_id as c18, 
                              ref_15.student_id as c19, 
                              ref_16.student_id as c20, 
                              (select student_id2 from students)
                                 as c21, 
                              (select student_id from students)
                                 as c22
                            from 
                              students as ref_18
                            where ref_17.student_id >
-- 1659933610
 ref_15.student_id)) 
                        or (ref_15.student_id ==
-- 915666051
 ref_17.student_id))))
            inner join students as ref_19
            on ((EXISTS (
                  select  
                      ref_19.student_id as c0, 
                      ref_16.student_id2 as c1, 
                      ref_20.student_id2 as c2, 
                      ref_19.student_id as c3, 
                      ref_20.student_id2 as c4, 
                      64 as c5, 
                      ref_19.student_id as c6, 
                      ref_15.student_id as c7
                    from 
                      students as ref_20
                    where ref_16.student_id LIKE
-- 1848764488
 ref_19.student_id2)) 
                and (ref_16.student_id LIKE
-- 1848764488
 ref_19.student_id2))
          on (ref_14.student_id LIKE
-- 790685205
 ref_12.student_id)
        on ((((ref_13.student_id LIKE
-- 790685205
 ref_16.student_id) 
                and ((ref_13.student_id MOD
-- 193462879
 ref_9.student_id) 
                  and ((select student_id from students)
                       <
-- 1963380683
 ref_12.student_id))) 
              and ((select student_id from students)
                   =
-- 560838779
 ref_19.student_id)) 
            and (EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_9.student_id2 as c1, 
                  ref_19.student_id as c2, 
                  71 as c3, 
                  ref_12.student_id2 as c4, 
                  ref_10.student_id2 as c5
                from 
                  students as ref_21
                where ref_19.student_id2 is NULL)))
      on (ref_14.student_id >
-- 1659933610
 ref_12.student_id)
  where ref_16.student_id >=
-- 756459200
 cast(null as DOUBLE)), 

jennifer_2 AS (select  
    subq_1.c8 as c0, 
    subq_1.c1 as c1
  from 
    (select  
          ref_22.student_id2 as c0, 
          ref_22.student_id2 as c1, 
          ref_22.student_id as c2, 
          ref_22.student_id as c3, 
          ref_22.student_id2 as c4, 
          ref_22.student_id as c5, 
          ref_22.student_id as c6, 
          ref_22.student_id as c7, 
          ref_22.student_id2 as c8
        from 
          students as ref_22
        where ref_22.student_id <
-- 1963380683
 (select student_id from students)
            ) as subq_1
  where subq_1.c3 is not NULL), 

jennifer_3 AS (select  
    REVERSE
-- 1998590590
(
      cast(cast(coalesce(case when subq_2.c0 is NULL then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) end
          ,
        REGEXP_REPLACE
-- 1274716492
(
          cast((select student_id from students)
             as DOUBLE),
          cast((select student_id2 from students)
             as TEXT))) as DOUBLE) as DOUBLE)) as c0, 
    subq_2.c0 as c1
  from 
    (select  
          67 as c0
        from 
          students as ref_23
        where ref_23.student_id2 is NULL) as subq_2
  where (EXISTS (
      select  
          ref_24.student_id as c0, 
          ref_24.student_id as c1, 
          case when (1=1) then ref_24.student_id2 else ref_24.student_id2 end
             as c2
        from 
          students as ref_24
        where ref_24.student_id >
-- 1659933610
 ref_24.student_id)) 
    and (case when cast(null as DOUBLE) <>
-- 1683951996
 (select student_id from students)
             then cast(null as DOUBLE) else cast(null as DOUBLE) end
         LIKE
-- 1848764488
 case when cast(null as DOUBLE) <
-- 1963380683
 case when (cast(null as DOUBLE) LIKE
-- 790685205
 cast(null as DOUBLE)) 
              or ((select student_id from students)
                   =
-- 560838779
 (select student_id from students)
                  ) then (select student_id from students)
               else (select student_id from students)
               end
             then (select student_id2 from students)
           else (select student_id2 from students)
           end
        )), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    case when subq_3.c0 is not NULL then subq_3.c0 else subq_3.c0 end
       as c2, 
    subq_3.c0 as c3
  from 
    (select  
          ref_26.student_id2 as c0
        from 
          students as ref_25
            right join students as ref_26
            on (ref_25.student_id >
-- 1659933610
 ref_26.student_id)
        where ref_26.student_id is NULL) as subq_3
  where ((select student_id from students)
         MOD
-- 193462879
 cast(nullif((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE)) 
    or ((select student_id from students)
         >
-- 1659933610
 cast(coalesce((select student_id from students)
          ,
        (select student_id from students)
          ) as DOUBLE))), 

jennifer_5 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_4.c7 as c1
  from 
    (select  
          ref_27.student_id as c0, 
          ref_27.student_id as c1, 
          ref_27.student_id2 as c2, 
          ref_27.student_id2 as c3, 
          ref_27.student_id2 as c4, 
          ref_27.student_id as c5, 
          ref_27.student_id2 as c6, 
          ref_27.student_id as c7, 
          ref_27.student_id2 as c8, 
          ref_27.student_id as c9, 
          ref_27.student_id as c10, 
          case when EXISTS (
              select  
                  ref_28.student_id as c0, 
                  ref_27.student_id2 as c1, 
                  ref_28.student_id2 as c2
                from 
                  students as ref_28
                where (((((ref_28.student_id2 LIKE
-- 1133480685
 ref_27.student_id) 
                          or (ref_28.student_id2 LIKE
-- 1133480685
 ref_27.student_id)) 
                        and (ref_28.student_id LIKE
-- 1848764488
 ref_28.student_id2)) 
                      and ((((1=1)) 
                          or ((1=1))) 
                        or ((1=1)))) 
                    or (ref_28.student_id =
-- 560838779
 ref_28.student_id)) 
                  or (ref_28.student_id <
-- 1963380683
 (select student_id from students)
                      )) then ref_27.student_id else ref_27.student_id end
             as c11, 
          ref_27.student_id2 as c12, 
          ref_27.student_id as c13, 
          ref_27.student_id2 as c14
        from 
          students as ref_27
        where ref_27.student_id =
-- 560838779
 ref_27.student_id) as subq_4
  where (case when (((subq_4.c1 !=
-- 1101902255
 subq_4.c9) 
              and (subq_4.c13 >
-- 1659933610
 subq_4.c1)) 
            and (((((subq_4.c9 ==
-- 915666051
 subq_4.c13) 
                    and (subq_4.c11 >
-- 1659933610
 subq_4.c9)) 
                  and (subq_4.c7 is not NULL)) 
                or (subq_4.c4 LIKE
-- 656766367
 subq_4.c12)) 
              and ((subq_4.c11 ==
-- 915666051
 subq_4.c11) 
                or (EXISTS (
                  select  
                      ref_29.student_id2 as c0, 
                      ref_29.student_id2 as c1, 
                      subq_4.c7 as c2, 
                      subq_4.c7 as c3, 
                      subq_4.c12 as c4, 
                      subq_4.c14 as c5, 
                      (select student_id2 from students)
                         as c6, 
                      (select student_id from students)
                         as c7
                    from 
                      students as ref_29
                    where cast(null as DOUBLE) >=
-- 756459200
 subq_4.c1))))) 
          and (subq_4.c7 <
-- 1963380683
 subq_4.c13) then subq_4.c6 else subq_4.c6 end
         LIKE
-- 656766367
 subq_4.c6) 
    and (cast(nullif(subq_4.c11,
        subq_4.c1) as DOUBLE) >
-- 1659933610
 subq_4.c10))
select  
    ref_35.c0 as c0
  from 
    jennifer_5 as ref_30
        left join jennifer_0 as ref_31
          inner join jennifer_1 as ref_32
              inner join jennifer_0 as ref_33
              on (ref_32.c3 =
-- 560838779
 ref_32.c3)
            left join students as ref_34
            on ((ref_34.student_id <>
-- 1683951996
 (select student_id from students)
                    ) 
                or (((1=1)) 
                  and ((ref_34.student_id2 is not NULL) 
                    or (ref_33.c2 <=
-- 732840718
 ref_32.c3))))
          on (ref_32.c3 MOD
-- 193462879
 ref_33.c2)
        on (ref_31.c2 <>
-- 1683951996
 ref_30.c1)
      right join jennifer_5 as ref_35
        inner join (select  
              ref_36.c1 as c0, 
              ref_36.c0 as c1, 
              ref_36.c0 as c2, 
              ref_36.c1 as c3, 
              ref_36.c1 as c4, 
              73 as c5, 
              (select student_id2 from students)
                 as c6, 
              ref_36.c0 as c7, 
              ref_36.c0 as c8, 
              ref_36.c0 as c9, 
              ref_36.c1 as c10, 
              ref_36.c1 as c11, 
              ref_36.c1 as c12, 
              ref_36.c1 as c13, 
              ref_36.c0 as c14, 
              ref_36.c1 as c15, 
              ref_36.c1 as c16, 
              ref_36.c0 as c17
            from 
              jennifer_2 as ref_36
            where cast(null as DOUBLE) ==
-- 915666051
 cast(null as DOUBLE)) as subq_5
        on (ref_35.c1 <=
-- 732840718
 ref_35.c1)
      on (ref_31.c1 = subq_5.c5 )
  where (1=1)
