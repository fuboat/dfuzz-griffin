WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          ref_3.student_id as c0, 
          ref_2.ttt as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.student_id4 as c5, 
          ref_1.student_id4 as c6, 
          ref_3.student_id as c7, 
          ref_3.student_id2 as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10, 
          ref_3.student_id2 as c11, 
          ref_0.student_id4 as c12, 
          ref_0.student_id4 as c13, 
          ref_0.ttt as c14
        from 
          students3 as ref_0
              inner join students3 as ref_1
                right join students3 as ref_2
                on (ref_1.xxxxxxxx >=
-- 1137949908
 ref_2.ttt)
              on (ref_2.student_id4 /
-- 1350573793
 ref_0.xxxxxxxx)
            left join students as ref_3
            on (ref_0.student_id4 = ref_3.student_id )
        where EXISTS (
          select  
              ref_0.student_id4 as c0, 
              ref_3.student_id3 as c1, 
              66 as c2, 
              ref_0.student_id4 as c3, 
              ref_4.student_id as c4
            from 
              students as ref_4
            where (1=1))) as subq_0
  where (select ttt from students3)
       is not NULL)
select  
    58 as c0, 
    79 as c1, 
    subq_1.c0 as c2
  from 
    (select  
              ref_5.c0 as c0
            from 
              jennifer_0 as ref_5
            where (ref_5.c1 *
-- 1573363368
 ref_5.c0) 
              or (ref_5.c1 OR
-- 1665204916
 ref_5.c0)) as subq_1
        left join students3 as ref_6
        on (ref_6.ttt ^
-- 1899058025
 ref_6.ttt)
      inner join students3 as ref_7
        inner join jennifer_0 as ref_8
        on (((((1=1)) 
                or (ref_8.c0 =
-- 1389867269
 ref_8.c0)) 
              and (ref_7.xxxxxxxx <=
-- 620145550
 ref_8.c0)) 
            or (ref_7.xxxxxxxx ||
-- 733327814
 null))
      on (EXISTS (
          select  
              ref_11.c0 as c0, 
              ref_11.c1 as c1, 
              ref_8.c0 as c2, 
              ref_8.c0 as c3, 
              subq_1.c0 as c4
            from 
              students as ref_9
                left join students as ref_10
                  left join jennifer_0 as ref_11
                  on ((((1<>1)) 
                        and ((1=1))) 
                      and ((1<>1)))
                on ((1=1))
            where ref_9.student_id2 is not NULL))
  where ref_7.student_id4 <
-- 1172755590
 VALUES
-- 588965557
(
      ref_7.ttt)
