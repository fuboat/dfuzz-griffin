WITH 
jennifer_0 AS (select  
    ref_5.xxxxxxxx as c0, 
    ref_5.student_id4 as c1
  from 
    students as ref_0
            inner join students as ref_1
                  left join students as ref_2
                  on ((select xxxxxxxx from students3)
                         =
-- 1827462271
 (select ttt from students3)
                        )
                inner join students as ref_3
                on (null XOR
-- 444843023
 null)
              right join students as ref_4
              on (ref_1.student_id is not NULL)
            on (null %
-- 2052854602
 null)
          inner join students3 as ref_5
          on (ref_4.student_id = ref_5.student_id4 )
        inner join students3 as ref_6
        on (ref_0.student_id2 = ref_6.student_id4 )
      inner join (select  
            ref_7.student_id3 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id3 as c2, 
            ref_7.student_id2 as c3
          from 
            students as ref_7
          where (select ttt from students3)
               <=
-- 1308330959
 ref_7.student_id2) as subq_0
      on ((ref_6.ttt >
-- 1503075218
 subq_0.c1) 
          or (ref_2.student_id &
-- 1939309556
 ref_3.student_id2))
  where (EXISTS (
      select  
          nullif(ref_1.student_id3,
            ref_1.student_id2) as c0, 
          subq_0.c1 as c1, 
          subq_0.c2 as c2, 
          ref_1.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_2.student_id2 as c5, 
          ref_8.student_id as c6, 
          ref_8.student_id3 as c7, 
          ref_2.student_id2 as c8, 
          ref_5.xxxxxxxx as c9, 
          ref_2.student_id2 as c10, 
          ref_2.student_id2 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id2 as c13, 
          64 as c14, 
          ref_8.student_id as c15, 
          ref_4.student_id as c16, 
          ref_2.student_id as c17
        from 
          students as ref_8
        where ref_2.student_id3 is NULL)) 
    or ((1<>1)))
select  
    subq_3.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
              ref_9.c0 as c0
            from 
              jennifer_0 as ref_9
            where (null ||
-- 722480751
 ref_9.c1) 
              or (ref_9.c1 /
-- 1780391104
 ref_9.c1)) as subq_1
        left join (select  
              ref_10.student_id as c0
            from 
              students as ref_10
                left join students3 as ref_11
                on ((null AND
-- 1638341203
 ref_10.student_id) 
                    or (ref_10.student_id3 |
-- 2144072703
 ref_11.xxxxxxxx))
            where ref_11.student_id4 is NULL) as subq_2
        on (null |
-- 1799906078
 subq_1.c0)
      left join (select  
            ref_12.student_id as c0, 
            ref_12.student_id2 as c1
          from 
            students as ref_12
          where (select xxxxxxxx from students3)
               ||
-- 481651341
 null) as subq_3
      on (subq_1.c0 &&
-- 2108911563
 null)
  where ((subq_2.c0 |
-- 169916240
 subq_3.c0) 
      or ((subq_2.c0 &
-- 1526901068
 VALUES
-- 1544183718
(
            subq_3.c1)) 
        and (subq_1.c0 *
-- 1769130908
 subq_3.c0))) 
    and (null <
-- 880210192
 subq_3.c0)
