WITH 
jennifer_0 AS (select  
    ref_6.student_id as c0, 
    ref_0.student_id2 as c1, 
    ref_2.student_id2 as c2, 
    ref_2.student_id as c3, 
    ref_0.student_id as c4, 
    case when (ref_2.student_id >
-- 1281957436
 ref_0.student_id) 
        or (((1<>1)) 
          or (EXISTS (
            select  
                (select student_id from students)
                   as c0, 
                ref_3.student_id as c1, 
                ref_3.student_id2 as c2, 
                ref_4.student_id as c3, 
                ref_2.student_id as c4, 
                ref_6.student_id as c5, 
                ref_3.student_id as c6, 
                ref_3.student_id as c7
              from 
                students as ref_9
              where (1<>1)))) then ref_2.student_id2 else ref_2.student_id2 end
       as c5, 
    ref_6.student_id as c6, 
    TRIM
-- 736581905
(
      cast(ref_5.student_id as DOUBLE)) as c7, 
    47 as c8, 
    ref_2.student_id as c9, 
    ref_4.student_id as c10, 
    ref_5.student_id as c11, 
    ref_5.student_id as c12, 
    ref_7.student_id as c13, 
    ref_7.student_id as c14, 
    ref_5.student_id2 as c15, 
    ref_5.student_id as c16, 
    ref_0.student_id2 as c17, 
    ref_2.student_id as c18, 
    ref_4.student_id2 as c19, 
    ref_7.student_id2 as c20, 
    ref_0.student_id2 as c21
  from 
    students as ref_0
      inner join students as ref_1
            right join students as ref_2
              inner join students as ref_3
              on (ref_3.student_id is NULL)
            on (ref_3.student_id >
-- 1281957436
 ref_3.student_id)
          left join students as ref_4
            inner join students as ref_5
            on (ref_4.student_id MOD
-- 408671759
 ref_4.student_id)
          on (ref_2.student_id <
-- 1542106687
 (select student_id from students)
                )
        right join students as ref_6
          right join students as ref_7
          on (ref_7.student_id =
-- 966488613
 ref_7.student_id)
        on (EXISTS (
            select  
                (select student_id2 from students)
                   as c0
              from 
                students as ref_8
              where ref_8.student_id >=
-- 701807124
 cast(null as DOUBLE)))
      on (ref_4.student_id >=
-- 701807124
 ref_5.student_id)
  where (ref_2.student_id =
-- 966488613
 ref_1.student_id) 
    and (ref_4.student_id !=
-- 1591776790
 ref_7.student_id)), 

jennifer_1 AS (select  
    subq_0.c4 as c0
  from 
    students as ref_10
        inner join students as ref_11
        on ((ref_11.student_id2 LIKE
-- 1932874974
 ref_10.student_id) 
            and (cast(null as DOUBLE) ==
-- 2022337363
 ref_10.student_id))
      right join students as ref_12
        inner join (select  
              ref_14.student_id as c0, 
              ref_14.student_id2 as c1, 
              ref_14.student_id2 as c2, 
              ref_14.student_id as c3, 
              ref_13.student_id2 as c4, 
              ref_13.student_id2 as c5, 
              ref_14.student_id2 as c6, 
              ref_13.student_id as c7
            from 
              students as ref_13
                left join students as ref_14
                on (ref_14.student_id >=
-- 701807124
 ref_14.student_id)
            where ref_14.student_id is NULL) as subq_0
        on (subq_0.c3 >
-- 1281957436
 subq_0.c7)
      on (subq_0.c0 >=
-- 701807124
 subq_0.c7)
  where ref_11.student_id LIKE
-- 1712268428
 case when subq_0.c7 LIKE
-- 1648609
 ref_12.student_id then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_15.student_id as c0, 
                  (select student_id from students)
                     as c1, 
                  ref_20.student_id as c2, 
                  ref_21.student_id as c3, 
                  ref_19.student_id as c4, 
                  ref_21.student_id2 as c5, 
                  ref_16.student_id as c6, 
                  ref_22.student_id as c7
                from 
                  students as ref_22
                where (ref_15.student_id2 LIKE
-- 1932874974
 ref_21.student_id) 
                  or ((1=1))) then ref_18.student_id2 else ref_18.student_id2 end
             as c0
        from 
          students as ref_15
            left join students as ref_16
                left join students as ref_17
                on (ref_16.student_id2 LIKE
-- 689155066
 ref_17.student_id2)
              inner join students as ref_18
                  inner join students as ref_19
                  on ((cast(null as DOUBLE) >
-- 1281957436
 ref_19.student_id) 
                      and ((((1<>1)) 
                          and ((select student_id from students)
                               >
-- 1281957436
 ref_18.student_id)) 
                        or (ref_19.student_id2 is not NULL)))
                left join students as ref_20
                  left join students as ref_21
                  on (((((select student_id2 from students)
                               is not NULL) 
                          and (ref_20.student_id <
-- 1542106687
 ref_21.student_id)) 
                        or (cast(null as DOUBLE) <
-- 1542106687
 ref_21.student_id)) 
                      or (((1<>1)) 
                        or (ref_21.student_id >=
-- 701807124
 ref_20.student_id)))
                on ((ref_18.student_id MOD
-- 408671759
 ref_21.student_id) 
                    and (ref_18.student_id2 is NULL))
              on (ref_18.student_id LIKE
-- 1712268428
 (select student_id2 from students)
                    )
            on ((cast(null as DOUBLE) <>
-- 336728279
 ref_15.student_id) 
                or ((1=1)))
        where (ref_18.student_id ==
-- 2022337363
 ref_17.student_id) 
          and (ref_16.student_id2 is not NULL)) as subq_1
  where case when (EXISTS (
          select  
              (select student_id2 from students)
                 as c0, 
              subq_1.c0 as c1, 
              ref_23.student_id2 as c2, 
              (select student_id from students)
                 as c3, 
              subq_1.c0 as c4, 
              subq_1.c0 as c5, 
              ref_23.student_id as c6, 
              subq_1.c0 as c7, 
              ref_23.student_id2 as c8, 
              ref_23.student_id2 as c9, 
              92 as c10, 
              ref_23.student_id2 as c11
            from 
              students as ref_23
            where ref_23.student_id <>
-- 336728279
 ref_23.student_id)) 
        or (cast(coalesce((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE) LIKE
-- 1712268428
 subq_1.c0) then case when (select student_id from students)
             <
-- 1542106687
 (select student_id from students)
             then (select student_id from students)
           else (select student_id from students)
           end
         else case when (select student_id from students)
             <
-- 1542106687
 (select student_id from students)
             then (select student_id from students)
           else (select student_id from students)
           end
         end
       <
-- 1542106687
 case when (select student_id from students)
           ==
-- 2022337363
 cast(null as DOUBLE) then case when ((select student_id from students)
               <=
-- 813592586
 (select student_id from students)
              ) 
          and ((select student_id from students)
               =
-- 966488613
 (select student_id from students)
              ) then case when ((select student_id from students)
                 <>
-- 336728279
 (select student_id from students)
                ) 
            and (subq_1.c0 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           else case when ((select student_id from students)
                 <>
-- 336728279
 (select student_id from students)
                ) 
            and (subq_1.c0 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           end
         else case when ((select student_id from students)
               <=
-- 813592586
 (select student_id from students)
              ) 
          and ((select student_id from students)
               =
-- 966488613
 (select student_id from students)
              ) then case when ((select student_id from students)
                 <>
-- 336728279
 (select student_id from students)
                ) 
            and (subq_1.c0 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           else case when ((select student_id from students)
                 <>
-- 336728279
 (select student_id from students)
                ) 
            and (subq_1.c0 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           end
         end
      )
select  
    (select student_id2 from students)
       as c0, 
    subq_2.c2 as c1, 
    subq_2.c2 as c2, 
    subq_2.c2 as c3, 
    subq_2.c2 as c4, 
    subq_2.c1 as c5, 
    subq_2.c0 as c6, 
    subq_2.c2 as c7, 
    subq_2.c2 as c8
  from 
    (select  
          ref_24.c0 as c0, 
          ref_24.c3 as c1, 
          ref_25.c12 as c2
        from 
          jennifer_2 as ref_24
            left join jennifer_0 as ref_25
            on (ref_25.c0 LIKE
-- 1648609
 ref_25.c3)
        where EXISTS (
          select  
              ref_26.c2 as c0, 
              ref_25.c6 as c1, 
              ref_26.c1 as c2, 
              ref_25.c0 as c3
            from 
              jennifer_2 as ref_26
                inner join students as ref_27
                on (ref_27.student_id2 LIKE
-- 1932874974
 ref_25.c18)
            where (EXISTS (
                select  
                    ref_28.student_id2 as c0
                  from 
                    students as ref_28
                  where ref_25.c18 LIKE
-- 1648609
 ref_25.c10)) 
              or (ref_27.student_id is NULL))) as subq_2
  where subq_2.c2 is NULL
