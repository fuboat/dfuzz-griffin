WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c2 as c2, 
    subq_0.c1 as c3
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_1.student_id as c2
        from 
          students as ref_0
            right join students as ref_1
            on (ref_1.student_id <=
-- 813592586
 cast(null as DOUBLE))
        where ref_0.student_id >=
-- 701807124
 ref_0.student_id) as subq_0
  where subq_0.c1 !=
-- 1591776790
 case when (subq_0.c1 <=
-- 813592586
 subq_0.c1) 
        and (subq_0.c2 <>
-- 336728279
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_1 AS (select  
    case when subq_1.c8 >=
-- 701807124
 subq_1.c0 then subq_1.c6 else subq_1.c6 end
       as c0, 
    47 as c1, 
    subq_1.c7 as c2, 
    subq_1.c5 as c3, 
    subq_1.c6 as c4, 
    subq_1.c7 as c5, 
    subq_1.c8 as c6, 
    subq_1.c4 as c7, 
    subq_1.c10 as c8, 
    subq_1.c1 as c9, 
    subq_1.c8 as c10, 
    subq_1.c5 as c11, 
    REGEXP_LIKE
-- 1075669741
(
      cast(subq_1.c1 as TEXT),
      cast(cast(null as TEXT) as TEXT)) as c12, 
    subq_1.c5 as c13, 
    (select student_id2 from students)
       as c14, 
    subq_1.c2 as c15, 
    subq_1.c3 as c16, 
    subq_1.c10 as c17, 
    subq_1.c2 as c18, 
    1 as c19, 
    subq_1.c4 as c20, 
    subq_1.c7 as c21, 
    subq_1.c3 as c22
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id2 as c1, 
                  ref_3.student_id2 as c2, 
                  ref_3.student_id as c3
                from 
                  students as ref_3
                where ref_3.student_id2 LIKE
-- 689155066
 (select student_id2 from students)
                    ) then ref_2.student_id else ref_2.student_id end
             as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id2 as c6, 
          (select student_id from students)
             as c7, 
          ref_2.student_id as c8, 
          ref_2.student_id2 as c9, 
          ref_2.student_id2 as c10
        from 
          students as ref_2
        where ((1=1)) 
          and ((ref_2.student_id is not NULL) 
            and (((1<>1)) 
              or (cast(null as DOUBLE) ==
-- 2022337363
 ref_2.student_id)))) as subq_1
  where subq_1.c0 >=
-- 701807124
 case when ExtractValue
-- 218574358
(
          cast(subq_1.c3 as DOUBLE),
          cast(subq_1.c9 as TEXT)) LIKE
-- 1648609
 subq_1.c3 then subq_1.c0 else subq_1.c0 end
      )
select  
    REPLACE
-- 854428386
(
      cast(cast(null as TEXT) as TEXT),
      cast(subq_2.c1 as DOUBLE)) as c0, 
    subq_2.c0 as c1, 
    subq_2.c2 as c2
  from 
    (select  
          ref_7.c1 as c0, 
          ref_5.c3 as c1, 
          ref_5.c2 as c2
        from 
          students as ref_4
              left join jennifer_0 as ref_5
                inner join jennifer_0 as ref_6
                on (ref_5.c3 = ref_6.c1 )
              on (ref_4.student_id2 LIKE
-- 1932874974
 ref_6.c2)
            right join jennifer_1 as ref_7
            on (EXISTS (
                select  
                    ref_4.student_id2 as c0, 
                    ref_7.c7 as c1, 
                    ref_7.c10 as c2, 
                    (select student_id2 from students)
                       as c3, 
                    ref_6.c0 as c4, 
                    ref_4.student_id as c5, 
                    ref_8.student_id as c6, 
                    ref_8.student_id2 as c7
                  from 
                    students as ref_8
                  where EXISTS (
                    select  
                        ref_8.student_id2 as c0, 
                        ref_9.c3 as c1, 
                        ref_9.c3 as c2, 
                        ref_5.c0 as c3
                      from 
                        jennifer_0 as ref_9
                      where ref_7.c2 <
-- 1542106687
 ref_8.student_id)))
        where (cast(null as DOUBLE) >
-- 1281957436
 ref_5.c2) 
          and (ref_7.c16 =
-- 966488613
 ref_7.c18)) as subq_2
  where subq_2.c1 is NULL
