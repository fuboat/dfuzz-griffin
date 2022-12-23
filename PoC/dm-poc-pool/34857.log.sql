WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c2 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c1 as c6, 
    RIGHT
-- 276217690
(
      cast(subq_1.c2 as INT),
      cast(subq_1.c0 as INT)) as c7, 
    subq_1.c1 as c8, 
    subq_1.c0 as c9
  from 
    (select  
          subq_0.c0 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          case when ((subq_0.c0 MOD
-- 356341138
 subq_0.c0) 
                and (subq_0.c0 is not NULL)) 
              and ((EXISTS (
                  select  
                      subq_0.c1 as c0, 
                      subq_0.c0 as c1, 
                      subq_0.c1 as c2, 
                      (select student_id3 from students)
                         as c3, 
                      ref_1.student_id3 as c4, 
                      ref_1.student_id as c5, 
                      subq_0.c1 as c6, 
                      ref_1.student_id3 as c7, 
                      (select xxxxxxxx from students3)
                         as c8, 
                      subq_0.c1 as c9, 
                      ref_1.student_id2 as c10, 
                      (select student_id from students)
                         as c11, 
                      subq_0.c0 as c12
                    from 
                      students as ref_1
                    where subq_0.c1 LIKE
-- 2063018202
 ref_1.student_id3)) 
                and (subq_0.c0 MOD
-- 356341138
 subq_0.c0)) then subq_0.c0 else subq_0.c0 end
             as c2
        from 
          (select  
                (select student_id from students)
                   as c0, 
                ref_0.xxxxxxxx as c1
              from 
                students3 as ref_0
              where (1<>1)) as subq_0
        where subq_0.c0 =
-- 1665676898
 subq_0.c0) as subq_1
  where (cast(coalesce(subq_1.c0,
        subq_1.c2) as INT) <=
-- 1483732493
 subq_1.c0) 
    and (subq_1.c0 ==
-- 878786386
 subq_1.c0)), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_2.c7 as c1
  from 
    (select  
            ref_2.xxxxxxxx as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_2.xxxxxxxx as c5, 
            (select xxxxxxxx from students3)
               as c6, 
            ref_2.xxxxxxxx as c7
          from 
            students3 as ref_2
          where 70 LIKE
-- 1123716509
 (select student_id from students)
              ) as subq_2
      inner join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id as c1
          from 
            students as ref_3
          where ref_3.student_id3 <
-- 352964522
 (select student_id from students)
              ) as subq_3
      on ((subq_2.c4 is NULL) 
          or ((1<>1)))
  where EXISTS (
    select  
        subq_2.c4 as c0, 
        ref_4.student_id as c1, 
        ref_4.student_id as c2, 
        ref_4.student_id as c3, 
        ref_4.student_id2 as c4, 
        ref_4.student_id3 as c5, 
        ref_4.student_id as c6
      from 
        students as ref_4
      where subq_2.c5 LIKE
-- 257164626
 subq_2.c4))
select  
    subq_4.c2 as c0
  from 
    (select  
          ref_5.xxxxxxxx as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_6.c7 as c2, 
          ref_6.c8 as c3, 
          ref_5.xxxxxxxx as c4, 
          ref_6.c2 as c5, 
          ref_5.xxxxxxxx as c6, 
          ref_5.xxxxxxxx as c7, 
          ref_6.c1 as c8, 
          (select student_id3 from students)
             as c9, 
          ref_6.c5 as c10, 
          ref_6.c8 as c11, 
          ref_5.xxxxxxxx as c12, 
          ref_5.xxxxxxxx as c13, 
          ref_5.xxxxxxxx as c14, 
          ref_5.xxxxxxxx as c15, 
          ref_6.c5 as c16, 
          77 as c17, 
          ref_5.xxxxxxxx as c18, 
          ref_6.c5 as c19
        from 
          students3 as ref_5
            inner join jennifer_0 as ref_6
            on (EXISTS (
                select  
                    ref_7.c1 as c0
                  from 
                    jennifer_0 as ref_7
                  where (1<>1)))
        where ref_6.c9 MOD
-- 356341138
 ref_6.c2) as subq_4
  where (1=1)
