WITH 
jennifer_0 AS (select  
    ref_7.xxxxxxxx as c0, 
    coalesce(ref_2.student_id,
      ref_4.student_id2) as c1, 
    subq_0.c0 as c2, 
    nullif(ref_7.student_id4,
      ref_8.student_id4) as c3, 
    ref_8.ttt as c4, 
    ref_6.student_id4 as c5, 
    ref_6.ttt as c6, 
    ref_9.xxxxxxxx as c7, 
    subq_1.c3 as c8, 
    ref_7.xxxxxxxx as c9, 
    ref_8.xxxxxxxx as c10, 
    ref_8.ttt as c11, 
    ref_8.xxxxxxxx as c12, 
    ref_3.student_id2 as c13, 
    nullif(ref_6.xxxxxxxx,
      ref_7.xxxxxxxx) as c14
  from 
    (select  
              ref_0.student_id as c0, 
              ref_1.student_id3 as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
                left join students as ref_1
                on ((select student_id4 from students3)
                       *
-- 150122846
 (select ttt from students3)
                      )
            where (ref_0.student_id is NULL) 
              or (((select ttt from students3)
                     |
-- 262692685
 ref_0.student_id2) 
                or (((select xxxxxxxx from students3)
                       =
-- 195740084
 null) 
                  and ((((select ttt from students3)
                           <=
-- 745425661
 null) 
                      or ((1<>1))) 
                    and ((null /
-- 1351797369
 null) 
                      and ((select ttt from students3)
                           OR
-- 1505193512
 (select xxxxxxxx from students3)
                          )))))) as subq_0
        left join students as ref_2
            left join students as ref_3
                inner join students as ref_4
                on (EXISTS (
                    select  
                        ref_4.student_id3 as c0, 
                        ref_5.student_id4 as c1
                      from 
                        students3 as ref_5
                      where ref_5.ttt >
-- 1371499336
 ref_5.xxxxxxxx))
              right join students3 as ref_6
              on (ref_6.ttt MOD
-- 1989806367
 ref_6.xxxxxxxx)
            on (ref_2.student_id3 = ref_6.student_id4 )
          inner join students3 as ref_7
          on (null *
-- 1409959708
 ref_4.student_id2)
        on (ref_6.student_id4 XOR
-- 716334471
 ref_6.ttt)
      right join students3 as ref_8
          inner join students3 as ref_9
          on ((ref_8.student_id4 *
-- 150122846
 ref_8.ttt) 
              or (ref_9.ttt !=
-- 596516649
 ref_9.xxxxxxxx))
        left join (select  
              63 as c0, 
              ref_10.student_id3 as c1, 
              ref_10.student_id3 as c2, 
              ref_10.student_id3 as c3, 
              ref_11.ttt as c4
            from 
              students as ref_10
                inner join students3 as ref_11
                  inner join students3 as ref_12
                  on ((1=1))
                on ((ref_10.student_id =
-- 555996658
 ref_12.student_id4) 
                    or ((91 OR
-- 309198987
 (select xxxxxxxx from students3)
                          ) 
                      and (ref_12.student_id4 LIKE
-- 561717988
 ref_12.xxxxxxxx)))
            where ref_10.student_id %
-- 412776091
 73) as subq_1
        on (ref_9.ttt = subq_1.c4 )
      on (ref_7.student_id4 is NULL)
  where (((1<>1)) 
      or (ref_8.ttt MOD
-- 1175526309
 VALUES
-- 1851329519
(
          ref_7.ttt))) 
    or (ref_9.xxxxxxxx &
-- 317097467
 case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ))
select  
    subq_2.c1 as c0, 
    subq_2.c3 as c1, 
    subq_2.c3 as c2, 
    coalesce(31,
      subq_2.c3) as c3, 
    subq_2.c2 as c4
  from 
    (select  
          ref_16.ttt as c0, 
          ref_13.student_id2 as c1, 
          ref_16.student_id4 as c2, 
          ref_16.student_id4 as c3
        from 
          students as ref_13
              right join jennifer_0 as ref_14
              on ((ref_14.c11 is not NULL) 
                  and ((select xxxxxxxx from students3)
                       OR
-- 1251300606
 ref_14.c8))
            left join jennifer_0 as ref_15
              right join students3 as ref_16
              on (ref_15.c4 ||
-- 927376882
 ref_16.ttt)
            on (ref_16.ttt LIKE
-- 1455590964
 ref_16.xxxxxxxx)
        where ref_14.c1 <
-- 740759355
 ref_15.c7) as subq_2
  where ((1=1)) 
    and (((select student_id4 from students3)
           >=
-- 1129033333
 subq_2.c1) 
      or (subq_2.c0 >=
-- 1137949908
 coalesce((select xxxxxxxx from students3)
            ,
          LOCATE
-- 596769257
(
            34,
            subq_2.c1))))
