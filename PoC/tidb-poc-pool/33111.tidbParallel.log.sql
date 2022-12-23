WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c4 as c1, 
    subq_0.c3 as c2, 
    subq_0.c0 as c3, 
    subq_0.c5 as c4, 
    subq_0.c3 as c5, 
    subq_0.c0 as c6, 
    CONCAT
-- 1003472374
(
      subq_0.c0) as c7
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx ^
-- 1365468160
 ref_0.xxxxxxxx) 
          and ((1=1))) as subq_0
  where EXISTS (
    select  
        ref_1.xxxxxxxx as c0
      from 
        students3 as ref_1
      where ELT
-- 1060507888
(
          subq_0.c5,
          UNCOMPRESSED_LENGTH
-- 2054273952
(
            subq_0.c4)) AND
-- 996947684
 35)), 

jennifer_1 AS (select  
    ref_2.student_id2 as c0, 
    ref_2.student_id3 as c1, 
    ref_2.student_id3 as c2, 
    ref_2.student_id as c3, 
    ref_2.student_id2 as c4, 
    31 as c5, 
    ref_2.student_id3 as c6, 
    ref_2.student_id as c7, 
    ref_2.student_id3 as c8, 
    ref_2.student_id3 as c9, 
    ref_2.student_id2 as c10, 
    ref_2.student_id2 as c11, 
    ref_2.student_id as c12, 
    TO_SECONDS
-- 1123735140
(
      (select xxxxxxxx from students3)
        ) as c13, 
    ref_2.student_id3 as c14, 
    ref_2.student_id2 as c15, 
    ref_2.student_id as c16, 
    ref_2.student_id3 as c17, 
    ref_2.student_id as c18
  from 
    students as ref_2
  where ref_2.student_id <
-- 338872657
 ref_2.student_id), 

jennifer_2 AS (select  
    ref_3.student_id as c0
  from 
    students as ref_3
          inner join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id3 as c1, 
                ref_4.student_id2 as c2, 
                ref_4.student_id2 as c3, 
                ref_4.student_id3 as c4
              from 
                students as ref_4
              where (ref_4.student_id3 >=
-- 1638341203
 (select xxxxxxxx from students3)
                    ) 
                or ((select ttt from students3)
                     /
-- 1307347180
 (select ttt from students3)
                    )) as subq_1
          on ((select student_id from students)
                 is not NULL)
        right join students3 as ref_5
          inner join students as ref_6
          on ((1<>1))
        on (ref_3.student_id = ref_6.student_id )
      inner join students as ref_7
          right join students as ref_8
              right join students as ref_9
              on ((select xxxxxxxx from students3)
                     <
-- 157840563
 (select ttt from students3)
                    )
            right join students as ref_10
            on (((ref_8.student_id |
-- 867266229
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_10.student_id &
-- 201412843
 null)) 
                or ((select xxxxxxxx from students3)
                     LIKE
-- 239306466
 null))
          on (ref_8.student_id is NULL)
        inner join (select  
              (select student_id2 from students)
                 as c0, 
              ref_11.student_id3 as c1, 
              ref_11.student_id as c2, 
              26 as c3
            from 
              students as ref_11
            where (select xxxxxxxx from students3)
                 >=
-- 7937732
 null) as subq_2
        on ((1=1))
      on (16 >
-- 2093655353
 ref_5.student_id4)
  where ref_5.xxxxxxxx ||
-- 1603444944
 (select ttt from students3)
      )
select  
    (select student_id2 from students)
       as c0, 
    SPACE
-- 547863821
(
      ref_12.c0) as c1, 
    ref_12.c0 as c2, 
    ref_12.c0 as c3, 
    ref_12.c0 as c4
  from 
    jennifer_2 as ref_12
  where (ref_12.c0 is NULL) 
    and (VALUES
-- 1882417411
(
        ref_12.c0) ||
-- 1142577956
 ref_12.c0)
