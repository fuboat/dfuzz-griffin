WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    87 as c1, 
    subq_0.c0 as c2, 
    subq_2.c2 as c3, 
    BIT_LENGTH
-- 2123967051
(
      case when subq_1.c3 <=
-- 1456549611
 subq_1.c5 then subq_2.c7 else subq_2.c7 end
        ) as c4, 
    subq_0.c2 as c5, 
    coalesce(subq_0.c2,
      subq_2.c4) as c6, 
    subq_1.c0 as c7, 
    IS_IPV4_MAPPED
-- 704457236
(
      subq_0.c1) as c8, 
    61 as c9, 
    nullif(subq_2.c2,
      subq_2.c10) as c10, 
    subq_1.c0 as c11, 
    subq_2.c0 as c12, 
    (select xxxxxxxx from students3)
       as c13, 
    subq_2.c3 as c14, 
    subq_0.c1 as c15, 
    subq_2.c0 as c16, 
    subq_2.c7 as c17, 
    subq_0.c3 as c18, 
    case when subq_2.c0 *
-- 968961127
 subq_1.c5 then subq_1.c3 else subq_1.c3 end
       as c19, 
    subq_0.c3 as c20, 
    nullif(subq_0.c0,
      subq_2.c7) as c21, 
    subq_0.c3 as c22, 
    subq_2.c7 as c23, 
    subq_0.c1 as c24
  from 
    (select  
            ref_0.student_id2 as c0, 
            (select student_id3 from students)
               as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id3 as c3
          from 
            students as ref_0
          where (select ttt from students3)
               /
-- 356314592
 ref_0.student_id3) as subq_0
      left join (select  
              ref_1.ttt as c0, 
              ref_1.ttt as c1, 
              ref_1.student_id4 as c2, 
              ref_1.ttt as c3, 
              ref_1.student_id4 as c4, 
              ref_1.xxxxxxxx as c5
            from 
              students3 as ref_1
            where (1=1)) as subq_1
        inner join (select  
              ref_2.student_id as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id3 as c2, 
              ref_3.student_id as c3, 
              (select student_id from students)
                 as c4, 
              ref_2.student_id as c5, 
              ref_3.student_id as c6, 
              ref_2.student_id3 as c7, 
              ref_4.ttt as c8, 
              ref_2.student_id2 as c9, 
              ref_3.student_id3 as c10
            from 
              students as ref_2
                inner join students as ref_3
                  inner join students3 as ref_4
                  on ((ref_4.ttt is NULL) 
                      and ((1<>1)))
                on (ref_4.xxxxxxxx OR
-- 1287087586
 ref_4.ttt)
            where EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_4.xxxxxxxx as c1, 
                  (select student_id4 from students3)
                     as c2, 
                  ref_3.student_id2 as c3
                from 
                  students as ref_5
                where null >
-- 1412609598
 ref_2.student_id2)) as subq_2
        on (((subq_2.c0 is not NULL) 
              or (subq_2.c4 is NULL)) 
            and (subq_2.c9 /
-- 1635051986
 subq_1.c5))
      on (((1<>1)) 
          or ((subq_1.c3 >
-- 459860081
 subq_1.c3) 
            or ((1=1))))
  where subq_2.c8 =
-- 2110122439
 VALUES
-- 545898702
(
      subq_2.c2))
select  
    ref_11.ttt as c0
  from 
    students3 as ref_6
        inner join jennifer_0 as ref_7
              right join students as ref_8
                right join students3 as ref_9
                on (((select xxxxxxxx from students3)
                         XOR
-- 1538545323
 ref_9.xxxxxxxx) 
                    or (ref_9.ttt &
-- 1615167308
 ref_9.ttt))
              on ((select student_id from students)
                     <=
-- 1651945308
 ref_7.c23)
            left join students3 as ref_10
            on (ref_10.ttt >=
-- 734673185
 ref_7.c15)
          left join students3 as ref_11
          on (ref_10.ttt /
-- 350091751
 (select xxxxxxxx from students3)
                )
        on (ref_11.ttt %
-- 1058371774
 ref_7.c8)
      left join jennifer_0 as ref_12
              left join jennifer_0 as ref_13
              on ((ref_12.c19 |
-- 1051185046
 ref_13.c13) 
                  and ((1<>1)))
            right join students as ref_14
            on ((1=1))
          inner join students3 as ref_15
          on ((1<>1))
        right join students3 as ref_16
        on (ref_15.xxxxxxxx !=
-- 1170388403
 ref_15.xxxxxxxx)
      on (ref_7.c11 *
-- 2011261157
 ref_9.ttt)
  where ref_10.xxxxxxxx LIKE
-- 1321185876
 ref_7.c7
